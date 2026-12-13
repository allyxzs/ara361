.PHONY: test demo serve grafico clean

test:
	chmod +x bin/ara361
	./bin/ara361 test

demo:
	./bin/ara361 demo

serve:
	./bin/ara361 serve

grafico:
	./bin/ara361 grafico > assets/grafico.svg

clean:
	rm -rf __pycache__ src/__pycache__

