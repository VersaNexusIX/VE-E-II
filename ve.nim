import os, osproc, strutils, httpclient, json, strformat, streams

const
  GithubUser = "VersaNexusIX"
  
  ColorPink = "\e[1;38;5;218m"
  ColorCyan = "\e[1;36m"
  ColorGreen = "\e[1;32m"
  ColorRed = "\e[1;31m"
  ColorYellow = "\e[1;33m"
  ColorWhite = "\e[1;37m"
  ColorReset = "\e[0m"
  ColorGray = "\e[1;90m"

proc printCute(text: string) =
  stdout.write(ColorPink & text & ColorReset & "\n")

proc printInfo(text: string) =
  stdout.write(ColorCyan & "[INFO] " & text & ColorReset & "\n")

proc printSuccess(text: string) =
  stdout.write(ColorGreen & "[SUCCESS] " & text & ColorReset & "\n")

proc printWarning(text: string) =
  stdout.write(ColorYellow & "[WARN] " & text & ColorReset & "\n")

proc printError(text: string) =
  stdout.write(ColorRed & "[ERROR] " & text & ColorReset & "\n")

proc ask(prompt: string, default: string = ""): string =
  let defText = if default != "": fmt" [{default}]" else: ""
  stdout.write(ColorPink & prompt & defText & ": " & ColorReset)
  let input = stdin.readLine()
  if input == "" and default != "": return default
  return input

proc clearScreen() =
  discard execShellCmd("clear") 
  if defined(windows): discard execShellCmd("cls")

proc printHeader() =
  clearScreen()
  stdout.write(ColorCyan & "╔════════════════════════════════════╗\n")
  stdout.write("║       ✨ VE-E-II Automation ✨     ║\n")
  stdout.write("╚════════════════════════════════════╝\n")
  stdout.write(ColorPink & "      (ﾉ◕ヮ◕)ﾉ*:･ﾟ✧\n" & ColorReset)

proc getAuthHeader(): HttpHeaders =
  let token = getEnv("GITHUB_TOKEN")
  if token == "":
    printError("Environment Variable 'GITHUB_TOKEN' is missing!")
    quit(1)
  return newHttpHeaders({
    "Authorization": "token " & token,
    "Content-Type": "application/json",
    "User-Agent": "VersaNexusIX-Bot"
  })

proc runGitSafe(args: openArray[string]): tuple[output: string, code: int] =
  try:
    var p = startProcess("git", args=args, options={poUsePath})
    let outp = p.outputStream.readAll().strip()
    let errp = p.errorStream.readAll().strip() 
    let code = p.waitForExit()
    p.close()
    
    if code != 0 and errp != "":
       return (outp & "\n" & errp, code)
    return (outp, code)
  except OSError:
    return ("Git binary not found", -1)

proc getGitOutput(args: openArray[string]): string =
  let (outp, code) = runGitSafe(args)
  if code == 0: return outp
  return ""

proc getBranchOrFallback(): string =
  let (outp, code) = runGitSafe(["rev-parse", "--abbrev-ref", "HEAD"])
  if code == 0 and outp != "HEAD" and outp != "":
    return outp
  
  let (defBranch, c2) = runGitSafe(["config", "--get", "init.defaultBranch"])
  if c2 == 0 and defBranch != "":
    return defBranch
    
  return "main" 

proc fetchLicenseContent(licenseKey: string): string =
  if licenseKey == "none": return ""
  let client = newHttpClient()
  client.headers = getAuthHeader()
  
  try:
    printInfo(fmt"Fetching license '{licenseKey}' via API...")
    let resp = client.request(fmt"https://api.github.com/licenses/{licenseKey}", httpMethod = HttpGet)
    if resp.code == Http200:
      let jsonBody = parseJson(resp.body)
      return jsonBody["body"].getStr()
  except:
    printWarning("Network error while fetching license.")
  finally:
    client.close()
  return ""

proc setupLocalRemote(name: string, protoChoice: string) =
  var targetUrl = ""
  if protoChoice == "2":
    targetUrl = fmt"https://github.com/{GithubUser}/{name}.git"
  else:
    targetUrl = fmt"git@github.com:{GithubUser}/{name}.git"

  if not dirExists(".git"):
    discard runGitSafe(["init"])
    discard runGitSafe(["remote", "add", "origin", targetUrl])
    printInfo(fmt"Git init & remote ({targetUrl}) added.")
  else:
    let (remotes, _) = runGitSafe(["remote", "-v"])
    if "origin" in remotes:
      let currentUrl = getGitOutput(["remote", "get-url", "origin"])
      if currentUrl != targetUrl:
        printWarning("Remote Conflict!")
        echo fmt"Current: {currentUrl}"
        echo fmt"Target : {targetUrl}"
        if ask("Overwrite remote origin? (y/n)", "n") == "y":
          discard runGitSafe(["remote", "set-url", "origin", targetUrl])
          printSuccess("Remote updated.")
        else:
          printInfo("Existing remote kept.")
      else:
        printInfo("Remote URL matches. Safe.")
    else:
      discard runGitSafe(["remote", "add", "origin", targetUrl])
      printSuccess("Remote origin added.")

proc createRepo() =
  printInfo("🌱 Setup New Repository...")
  
  let name = ask("Repo Name")
  let desc = ask("Description (Optional)")
  let privateStr = ask("Private? (y/n)", "n")
  let isPrivate = privateStr.normalize == "y"
  
  printCute("\nSelect Remote Protocol:")
  echo "1. SSH (git@github.com...)" 
  echo "2. HTTPS (https://github.com...)" 
  let protoChoice = ask("Choice", "1")
  
  let readmeStr = ask("Create README.md? (y/n)", "y")
  
  printCute("\nSelect License:")
  echo "1. MIT"
  echo "2. Apache 2.0"
  echo "3. GNU GPLv3"
  echo "4. Skip"
  let licChoice = ask("Choice", "4")
  var licKey = if licChoice == "1": "mit" elif licChoice == "2": "apache-2.0" elif licChoice == "3": "gpl-3.0" else: "none"

  let client = newHttpClient()
  client.headers = getAuthHeader()
  
  let body = %*{
    "name": name,
    "description": desc,
    "private": isPrivate
  }

  printInfo("Contacting Github API...")
  try:
    let response = client.request("https://api.github.com/user/repos", httpMethod = HttpPost, body = $body)
    
    if response.code == Http201:
      printSuccess(fmt"Repo '{name}' created! ✨")
      setupLocalRemote(name, protoChoice)
      
      if readmeStr.normalize == "y":
        if not fileExists("README.md"):
          writeFile("README.md", fmt"# {name}\n\n{desc}")
      
      if licKey != "none":
        let licContent = fetchLicenseContent(licKey)
        if licContent != "":
          writeFile("LICENSE", licContent)
          printSuccess("LICENSE file generated.")

    elif response.code == Http422:
      printWarning("Failed to create repo (422).")
      
      var msg = "Unknown Error"
      try:
        let errJson = parseJson(response.body)
        if errJson.hasKey("message"):
          msg = errJson["message"].getStr()
          
          if "name already exists" in msg:
            printWarning(fmt"Repository '{name}' already exists on Github!")
            if ask("Link this folder to the repo? (y/n)", "y") == "y":
              setupLocalRemote(name, protoChoice)
            return
            
          if errJson.hasKey("errors"):
             for e in errJson["errors"]:
               if e.hasKey("message"):
                 let subMsg = e["message"].getStr()
                 if "name already exists" in subMsg:
                    printWarning(fmt"Repository '{name}' already exists on Github!")
                    if ask("Link this folder to the repo? (y/n)", "y") == "y":
                      setupLocalRemote(name, protoChoice)
                    return
      except:
        msg = "Response JSON Invalid"
      
      printError("Github Refused: " & msg)

    else:
      printError("API Error: " & $response.code)
  except Exception as e:
    printError("Connection Error: " & e.msg)
  finally:
    client.close()

proc commitRepo() =
  printInfo("📝 Commit Changes...")
  
  let (status, code) = runGitSafe(["status", "-s"])
  if code != 0:
    printError("Not a git repo or git not initialized.")
    return

  if status == "":
    printWarning("No changes detected. 🍵")
    return

  echo ColorGray & status & ColorReset
  
  let msg = ask("Commit Message")
  if msg.strip() == "":
    printError("Message cannot be empty!")
    return

  discard runGitSafe(["add", "."])
  
  let (outp, c2) = runGitSafe(["commit", "-m", msg])
  
  if c2 == 0:
    printSuccess("Commit successful! (｡•̀ᴗ•́｡)و")
  else:
    printError("Commit failed:\n" & outp)

proc pushRepo() =
  printInfo("🚀 Preparing for Takeoff...")
  
  var branch = getBranchOrFallback()
  printInfo(fmt"Target Branch: {branch}")
  
  let (_, cCheck) = runGitSafe(["rev-parse", "--verify", "HEAD"])
  if cCheck != 0:
    printWarning("Repo is empty (No HEAD).")
    printInfo("Performing automatic Initial Commit...")
    discard runGitSafe(["add", "."])
    let (cOut, cCode) = runGitSafe(["commit", "-m", "Initial commit (VE-E-II auto)"])
    if cCode != 0:
       printError("Initial commit failed. Empty? " & cOut)
       return
    printSuccess("Initial commit created.")
    
    branch = getBranchOrFallback()

  printInfo(fmt"Pushing to origin/{branch}...")
  let (outp, code) = runGitSafe(["push", "-u", "origin", branch])
  
  if code == 0:
    printSuccess(fmt"Push successful! Code is safe in the cloud~ ☁️")
  else:
    printError("Push failed (Exit Code " & $code & "):")
    printError(outp)
    printInfo("Tips: Check connection, permissions, or try 'git pull' first.")

proc deleteRepo() =
  stdout.write(ColorRed & "\n⚠️  DANGER ZONE ⚠️\n" & ColorReset)
  let name = ask("Repo Name to Delete (Case Sensitive)")
  
  if ask(fmt"Type 'delete' to destroy '{name}'") != "delete":
    printSuccess("Cancelled. Repo is safe.")
    return

  let client = newHttpClient()
  client.headers = getAuthHeader()

  try:
    let url = fmt"https://api.github.com/repos/{GithubUser}/{name}"
    let response = client.request(url, httpMethod = HttpDelete)
    
    if response.code == Http204:
      printSuccess(fmt"Repo '{name}' has been deleted forever... (x_x)")
      if ask("Remove local remote origin? (y/n)", "n") == "y":
         discard runGitSafe(["remote", "remove", "origin"])
         printInfo("Local remote removed.")
    else:
      printError("API Delete Failed. Code: " & $response.code)
  except:
    printError("Connection Error.")
  finally:
    client.close()

proc main() =
  if getEnv("GITHUB_TOKEN") == "":
    printError("⚠️  GITHUB_TOKEN is missing!")
    printInfo("Tips: export GITHUB_TOKEN=ghp_xxxxxxxxxxxx")
    quit(1)

  while true:
    printHeader()
    let cwd = getCurrentDir()
    stdout.write(ColorGray & "Location: " & ColorWhite & cwd & "\n\n" & ColorReset)

    printCute("1. Create Repo (Robust)")
    printCute("2. Commit Repo (Secure)")
    printCute("3. Push Repo   (Auto-Init)")
    stdout.write(ColorRed & "4. Delete Repo\n" & ColorReset)
    stdout.write(ColorGray & "0. Exit\n" & ColorReset)

    let choice = ask("\nCommand [ve]")

    case choice
    of "1": createRepo()
    of "2": commitRepo()
    of "3": pushRepo()
    of "4": deleteRepo()
    of "0":
      printCute("\nBye bye! Happy Coding! (づ｡◕‿‿◕｡)づ")
      break
    else: discard
    
    stdout.write(ColorGray & "\n[Enter] to continue..." & ColorReset)
    discard stdin.readLine()

when isMainModule:
  main()

