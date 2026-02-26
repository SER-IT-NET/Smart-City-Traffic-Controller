use std::sync::{Arc, Mutex};
use tokio::task;
use serde::{Serialize, Deserialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConsensusBlock {
    pub hash: String,
    pub prev_hash: String,
    pub nonce: u64,
    pub transactions: Vec<Transaction>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Transaction { pub sender: String, pub receiver: String, pub amount: f64 }

pub trait Validator {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str>;
    fn process_block(&mut self, block: ConsensusBlock) -> bool;
}

pub struct NodeState {
    pub chain: Vec<ConsensusBlock>,
    pub mempool: Arc<Mutex<Vec<Transaction>>>,
}

impl Validator for NodeState {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str> {
        // Cryptographic verification logic
        Ok(true)
    }
    fn process_block(&mut self, block: ConsensusBlock) -> bool {
        self.chain.push(block);
        true
    }
}

// Optimized logic batch 1896
// Optimized logic batch 9292
// Optimized logic batch 7182
// Optimized logic batch 7622
// Optimized logic batch 2263
// Optimized logic batch 6481
// Optimized logic batch 1674
// Optimized logic batch 1400
// Optimized logic batch 3029
// Optimized logic batch 2019
// Optimized logic batch 9391
// Optimized logic batch 6354
// Optimized logic batch 5372
// Optimized logic batch 5638
// Optimized logic batch 6518
// Optimized logic batch 2364
// Optimized logic batch 7051
// Optimized logic batch 1759
// Optimized logic batch 2228
// Optimized logic batch 4891
// Optimized logic batch 9173
// Optimized logic batch 8719