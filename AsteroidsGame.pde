Spaceship ship;
Star[] stars;
ArrayList<Asteroid> rocks;

void setup() {
  size(600, 600);

  ship = new Spaceship();

  stars = new Star[100];
  for (int i = 0; i < stars.length; i++) {
    stars[i] = new Star();
  }

  rocks = new ArrayList<Asteroid>();
  for (int i = 0; i < 8; i++) {
    rocks.add(new Asteroid());
  }
}
