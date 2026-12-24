(defsystem "agent-runtime-protocol"
  :version "0.1.1"
  :description "CLOS agent runtime protocol for cl-stack (task lifecycle, workspaces, network policy)"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ((:version "cl-stack-pathlib" "0.11.0"))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "conditions")
               (:file "protocol")
               (:file "memory"))
  :in-order-to ((test-op (test-op "agent-runtime-protocol/tests"))))

(defsystem "agent-runtime-protocol/tests"
  :depends-on ("agent-runtime-protocol" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "protocol-test")
               (:file "lifecycle-test")
               (:file "restarts-test")
               (:file "demo-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
