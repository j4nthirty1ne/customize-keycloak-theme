import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import archiver from 'archiver';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Create dist directory for JAR if it doesn't exist
const distDir = path.join(__dirname, 'dist-jar');
if (!fs.existsSync(distDir)) {
  fs.mkdirSync(distDir, { recursive: true });
}

const themeVersion = '26.5.6';

// Create a JAR file (which is just a ZIP with .jar extension)
const output = fs.createWriteStream(path.join(distDir, `auto-offensive-login-theme-${themeVersion}.jar`));
const archive = archiver('zip', {
  zlib: { level: 9 }
});

output.on('close', function() {
  console.log(`✅ Theme JAR created: ${archive.pointer()} total bytes`);
  console.log(`📦 File: dist-jar/auto-offensive-login-theme-${themeVersion}.jar`);
  console.log('\n📝 Deployment Instructions:');
  console.log('1. Copy the JAR to: /path/to/keycloak/providers/');
  console.log('2. Run: keycloak/bin/kc.sh build');
  console.log('3. Run: keycloak/bin/kc.sh start');
  console.log('4. Set login theme to "auto-offensive-login" in Admin Console');
});

archive.on('error', function(err) {
  throw err;
});

archive.pipe(output);

// Add all packaging resources (META-INF + all themes).
const sourceDir = path.join(__dirname, 'maven-resources');
const addDirRecursive = (dir, archivePath = '') => {
  const files = fs.readdirSync(dir);
  files.forEach(file => {
    const filePath = path.join(dir, file);
    const stat = fs.statSync(filePath);
    const entryPath = archivePath ? path.join(archivePath, file) : file;
    if (stat.isDirectory()) {
      addDirRecursive(filePath, entryPath);
    } else {
      archive.file(filePath, { name: entryPath });
    }
  });
};

addDirRecursive(sourceDir);

archive.finalize();
