Following is the list of known usage of undefined behaviour. It might be intentional or not, fixing it is up for discussion.

* [Union in lockfree fixed queue](https://github.com/nem0/LumixEngine/blob/master/src/engine/core/mt/lock_free_fixed_queue.h#L176)
* [Possible memcpy of nonPODs in Array](https://github.com/nem0/LumixEngine/blob/master/src/engine/core/array.h#L235)