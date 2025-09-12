package main

import (
	"fmt"
	"sync"
	"time"
)

type Conta struct {
	saldo int
}

func (c *Conta) Saque(amount int) bool {
	if c.saldo  < amount {
		return false
	}
	time.Sleep(time.Millisecond)
	c.saldo -=  amount
	return true
}

func cliente(wg *sync.WaitGroup, nome string, c *Conta, amount int) {
	defer wg.Done()
	ok := c.Saque(amount)
	if ok {
		fmt.Printf("%s: saque de %d autorizado — novo saldo lido: %d\n", nome, amount, c.saldo)
	} else {
		fmt.Printf("%s: saque de %d recusado — saldo insuficiente\n", nome, amount)
	}
}

func main() {
	conta := &Conta{saldo: 100}
	var wg sync.WaitGroup
	wg.Add(2)

	go cliente(&wg, "Alice", conta, 75)
	go cliente(&wg, "Bob", conta, 75)

	wg.Wait()
	fmt.Printf("Saldo final da conta: %d\n", conta.saldo)
}
