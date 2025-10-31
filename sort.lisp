(defun find-max (vec)
  (let ((max (nth 0 vec)))
    (loop for i in vec do (if (> (nth i vec) max) (setf max i)))

    max))

(defun addr-indexing (vec)

  (let* ((max (find-max vec)) (arr (make-array (+ max 1) )) )
    (loop for i in vec do (incf (svref arr i)))
    (print arr)
    (setf vec '())
    (dotimes (i (length arr))
      (if (/= (aref arr i) 0) (dotimes (j (aref arr i)) (push i vec)) ))
    (nreverse vec))
)

(let ((vec '(7 1 2 3 2 1 1 3 7 5 10) ))
  (print vec)
  (print (addr-indexing vec))
  )


