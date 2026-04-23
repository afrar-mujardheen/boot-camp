Ball b;
int bounceCount=0;
void setup() {
size(600, 400); 
b = new Ball(300, 200,30);
textSize(32);
} 
void draw() {
background(0);
b.update(); 
b.display();

fill(255);
text("bounces:" +bounceCount,20,40);
} 
class Ball { 
float x, y; 
float vx, vy; 
float radius; 
color col;
float Speedup=1.1;
Ball(float tempX, float tempY, float tempR) {
x = tempX;
y = tempY;
radius = tempR; 
vx = 4;
vy = 3;
col = color(255);

 } 
 
 void update() {
 x = x + vx; 
 y = y + vy; 
 
 if (x - radius < 0 || x + radius > width) {
 vx = -vx*Speedup; 
 bounceCount++;
 } 
 
 if (y - radius < 0 || y + radius > height) { 
 vy = -vy*Speedup;
 bounceCount++;
 }
 }
 void display() {
   fill(col);
   noStroke();
   circle(x,y,radius*2);
 }
}
