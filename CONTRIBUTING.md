# Conventions de contribution

## Branches

Format : <type>/<description-en-kebab-case> (minuscules, tirets, sans accents ni parenthèses).
Exemples : chore/project-setup, chore/quality-tools, feat/db-user-status, fix/docker-postgres-port.

## Commits

Format : <type>(<scope>): <description> ou <type>: <description> (le scope est optionnel, ! autorisé avant : pour un changement cassant).
Règles : impératif, sans point final, 72 caractères maximum sur la première ligne.

## Types autorisés

• feat : nouvelle fonctionnalité
• fix : correction de bug ou de config cassée
• refactor : réorganisation à comportement identique
• chore : maintenance, config, outillage
• build : Dockerfile, extensions PHP, dépendances
• style : formatage (php-cs-fixer, Prettier)
• ci : pipeline CI
• test : ajout ou correction de tests
• docs : documentation uniquement

## Exemples de scopes Symfony (liste ouverte)

• docker : Dockerfile, compose.yaml, compose.override.yaml
• config : config/, .env, .gitignore
• db : migrations Doctrine, fixtures, pgAdmin / phpMyAdmin
• cs : configuration .php-cs-fixer.dist.php
• lint : configuration PHPStan, Prettier / lint-staged
• grumphp : configuration grumphp.yml
• deps : composer.json, package.json, Symfony Flex, AssetMapper / Webpack
• twig : templates dans templates/ (.twig, .html.twig)
• assets : CSS/SCSS, JS, images
• controller : contrôleurs et routes
• entity : entités Doctrine
• form : classes FormType et validation
• security : authentification, firewall, voters, rôles

## Vérifications automatiques avant commit

### GrumPHP vérifie automatiquement chaque commit :

• php-cs-fixer sur les fichiers .php
• PHPStan (phpstan.dist.neon) sur les fichiers .php
• Prettier via npx lint-staged sur .twig, .js, .ts, .json, .css, .scss, .md, .html
• Format du message de commit
