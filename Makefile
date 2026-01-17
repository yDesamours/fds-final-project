# Liste des fichiers à supprimer (glob patterns)
FILES := *.aux *.log *.toc *-plantuml.* *.idx

# Liste des fichiers PDF
PDFFILES := *.pdf

MAIN := main.tex

# Règle par défaut
all:
	@echo "Rien à faire par défaut"

clean:
	@echo Suppression des fichiers temporaires dans le dossier courant...
	@for %%f in ($(FILES)) do if exist %%f del /f /q %%f
	@echo Suppression dans tous les sous-dossiers...
	@for /r %%f in ($(FILES)) do if exist %%f del /f /q %%f
	@echo Fini.

cleanpdf:
	@echo Suppression des fichiers temporaires avant les PDFs...
	@$(MAKE) clean
	@echo Suppression des fichiers PDF dans le dossier courant...
	@for %%f in ($(PDFFILES)) do if exist "%%f" del /f /q "%%f"
	@echo Suppression des fichiers PDF dans tous les sous-dossiers...
	@for /r %%f in ($(PDFFILES)) do if exist "%%f" del /f /q "%%f"
	@echo Fichiers PDF supprimés.

build:
	@echo Compilation du document avec LuaLaTeX...
	@lualatex -interaction=nonstopmode -shell-escape $(MAIN)
	@biber $(MAIN)
	@lualatex -interaction=nonstopmode -shell-escape $(MAIN)
	@lualatex -interaction=nonstopmode -shell-escape $(MAIN)
	@echo Compilation terminée.