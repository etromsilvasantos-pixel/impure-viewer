import os
import sys
import time

# ANSI Color Codes for the authentic BBS/NFO feel
GREEN = "\033[1;32m"
CYAN = "\033[1;36m"
WHITE = "\033[1;37m"
RESET = "\033[0m"
BOLD = "\033[1m"

def clear_screen():
    os.system('clear' if os.name == 'posix' else 'cls')

def print_header():
    header = f"""{CYAN}
   __ ____ ___ _ __ ____ ___
  ____|__|_  _|_  \ |  |__  |___|
 :\   |  | \/ |/  / |  |  /_|___|___
 : :  !__!____!__!_____!____!___!   :
 | :                                :
 | :      IMPURE!ASCII 1940 #65     |
 | :                                |
 | :      med blommor i håret       |
 | |___  och snus under läppen  ____|
 |__  /___ _ _    ______________\\
   /_____________________ _ _      x0
{RESET}"""
    print(header)

def load_content():
    try:
        # Use absolute path to ensure it works from anywhere
        script_dir = os.path.dirname(os.path.abspath(__file__))
        file_path = os.path.join(script_dir, "nfo_content.txt")
        if not os.path.exists(file_path):
             # Fallback to local dir if script_dir fails
             file_path = "nfo_content.txt"
        
        with open(file_path, "r", encoding='utf-8', errors='ignore') as f:
            return f.read()
    except Exception as e:
        return f"Erro ao carregar conteúdo: {e}"

def main():
    try:
        clear_screen()
        print_header()
        
        content = load_content()
        
        # Process content to add some colors to specific sections
        lines = content.split('\n')
        for line in lines:
            if "/ i n f o /" in line or "/ c o n t a c t /" in line or "/ b o a r d s /" in line or "/ m e m b e r s /" in line or "/ g r e e t s /" in line:
                print(f"{CYAN}{line}{RESET}")
            elif line.startswith("/ ") or line.endswith(" /"):
                print(f"{GREEN}{line}{RESET}")
            elif "+" in line and ("port" in line or "bbs" in line):
                print(f"{WHITE}{line}{RESET}")
            else:
                print(line)
            time.sleep(0.005) # Faster scroll for better feel

        print(f"\n{CYAN}* 1 9 4 0 - 2 0 1 7 *{RESET}")
        print(f"{WHITE}seventy seven years of ascii art and counting!{RESET}")
        print(f"\n{BOLD}[ Pressione Enter para Sair ]{RESET}")
        
        # Handle EOFError in Termux
        try:
            input()
        except (EOFError, KeyboardInterrupt):
            pass
            
    except Exception as e:
        print(f"\nOcorreu um erro: {e}")

if __name__ == "__main__":
    main()
