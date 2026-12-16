Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461559;
	b=pxIXsWdnNWQ+dDGLuEhGnzxiQl2o742GpcoXe54u0lkw5ATMndwlhTiTOr3dShfpMPpQ
	 bllcdaNNLyYGEk3tzLJDdWRafRmthCvixOFrfFDZWHmnLZKeD/p/zpeTx7cWv4kJukM8b
	 V2mTqGJZy1ygxPczd2wzhayjfKn6ptGmvBeraJ+Y2lW1zZUE33y6DliEaDP1X6yqslbaG
	 2xY4cvls5WPwDOBLrY8TfAERF3Yt/eVnAM0DRbBMQqCoFmySxTK5ehcEfnscHcCo26Jwa
	 LskXPsJPWL6mG8IZ0qvmNJvug7stn221scuSVlOjrPLWC/CwvEJvbsBCW8IFZ4SLsHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uhzht3EkbOch2C5w76H4wur3uouXd2sl9TpEYvGLnEo=;
	b=sG/JWhth6axS3zMFO96uN3kQgT6xxbpC6h02ydFSL7jA31D9qqAw8L9o8vWBwducjcu0
	 IsbcfIxWlWebYb/fBeA6yPUeKllP4sIMk6Q+FOv6n357iFputVRHKKGIzcNnQN9MSrKkm
	 bYr4XjQaNV8A1bkzEHlHDeQYEIqpNoD2rSaV/pSI/Ev+Y7vr6YHmiyvKkGldf256pBlOD
	 nEzWzZWHcnGLZstvMa7AbeintyTBO33Pfon0HCly5e+9g+AOTAkqsXznSBu3rJUwdI8Ni
	 7WK/t4uUy+UvD09UO30Wlklxh7RBJMtRzgpv1HjBrVweQHUo+FXuJ2RyVzATZNA7uGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XaGJjCfW;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794E2606A696
	for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 22:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794E2606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XaGJjCfW
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4b2d1eb484aso118713b6e.2
        for <loongarch@lists.linux.dev>; Wed, 16 Dec 2026 14:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461558; x=1798066358; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhzht3EkbOch2C5w76H4wur3uouXd2sl9TpEYvGLnEo=;
        b=XaGJjCfWRkzliQ/I3t6WdWgaJZpD0NtIX59JlmKRejOsk904z2SMN5Xwh6GxUCeYRH
         ASEoQbsE+BcSUUtmtam4E7nFljQFbEhasryzkFuHSKZuQUXrGj26Db/lxmpdTD2orXh7
         CkWPNxH/J9IzFUEFhwhQxn4yxd273GS/HjeIlcv76KbnFhSoyE02Lb1mQTy6ynrI040T
         Pu10zRpJWQtPuvx4xtqxl7Awjui0GkRZs89rJv/sWVYNMqI2WFZDMgEiB1heKf/2JwIE
         xPgJ5l6CTKXmQVmSFOPTQWXCeQ56Tl7Zx5tWayGwbWBy6hlw+Bgb3DnyyruDKWeag5jO
         Ging==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461558; x=1798066358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhzht3EkbOch2C5w76H4wur3uouXd2sl9TpEYvGLnEo=;
        b=Mx5zS4sNAA7cFC9duzL3dNmSISEzgNcpwyo0MUNc8wnh2BZmi2CFGzy4h6nBqytY5U
         5yU2+K7SXq19AsgLRBfMHE01r7eVz5jS785Vv6vqPZYef7oAFnd9KAC4+x/hGXF7XBDT
         JiLYDxZEoGOSfW2L2FR8/SnchZWWm3vkMNj5j1ypUKEsBObfXyVzmY9oXXK62D5jDh6T
         JQlhhNf/P/Xhv5dUq5SWO8veZfP9iUdb0648bJw7sbgGrGjdPd1dRH3Vvwcze66/0TyE
         yOvV0xS1KeKYCWu184WC25VdSBJNdgwp/Pp2kIQsOhMCCIDytsD3eG6K9qXkYt9LGvCo
         jfDQ==
X-Gm-Message-State: AB4q+uESezjYf8pN4mR08VhFLXnnkUukaLurWGzF8OAlJoltZb93PVfm
	MInRzom2QqFKPOrV73MI2KqxrpK+TffUwB7tih5DaZt/I5wYRSW6ddXAe9GDyLaDRiMhoWt0Cql
	tACrWJQ==
X-Received: from ilbej12-n2.prod.google.com ([2002:a05:6e02:4e0c:20b0:54f:e34c:ecb])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4e:b0:55c:856:8216
 with SMTP id 5614622812f47-582426743e4mr2947871b6e.37.1797461558101; Wed, 16
 Dec 2026 14:52:38 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:16 +0000
In-Reply-To: <cover.1797456751.git.avagin@google.com>
X-Mailing-List: loongarch@lists.linux.dev
List-Id: <loongarch.lists.linux.dev>
List-Post: <mailto:loongarch@lists.linux.dev>
List-Help: <mailto:loongarch+help@lists.linux.dev>
List-Subscribe: <mailto:loongarch+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:loongarch+unsubscribe@lists.linux.dev>
List-Owner: <mailto:loongarch+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216225235.1537849-3-avagin@google.com>
Subject: [PATCH 3/3] KVM: selftests: Add test for failed kvm_gfn_to_hva_cache_init()
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a KVM x86 selftest verifying that a failed
kvm_gfn_to_hva_cache_init() leaves an already-initialized
gfn_to_hva_cache intact:

- gfn_to_hva_cache.vapic: verifies that after a valid
  KVM_SET_VAPIC_ADDR and a subsequent failed KVM_SET_VAPIC_ADDR with an
  unbacked GPA, both sync_to_vapic() and sync_from_vapic() continue to
  work against the original VAPIC page.
- gfn_to_hva_cache.vmx_link_ptr: verifies that after launching L2 with
  a valid VMCS_LINK_POINTER and failing a resume with an unbacked
  VMCS_LINK_POINTER (ENTRY_FAIL_VMCS_LINK_PTR), restoring the original
  VMCS_LINK_POINTER succeeds instead of failing due to a corrupted
  shadow_vmcs12_cache.

Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   7 +
 .../selftests/kvm/x86/gfn_to_hva_cache_test.c | 217 ++++++++++++++++++
 3 files changed, 225 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..49c17c3fa618 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -83,6 +83,7 @@ TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
 TEST_GEN_PROGS_x86 += x86/fix_hypercall_test
+TEST_GEN_PROGS_x86 += x86/gfn_to_hva_cache_test
 TEST_GEN_PROGS_x86 += x86/hwcr_msr_test
 TEST_GEN_PROGS_x86 += x86/hyperv_clock
 TEST_GEN_PROGS_x86 += x86/hyperv_cpuid
diff --git a/tools/testing/selftests/kvm/include/x86/vmx.h b/tools/testing/selftests/kvm/include/x86/vmx.h
index 8fd97434eee5..ff2c7e7312d0 100644
--- a/tools/testing/selftests/kvm/include/x86/vmx.h
+++ b/tools/testing/selftests/kvm/include/x86/vmx.h
@@ -101,6 +101,13 @@
 
 #define EXIT_REASON_FAILED_VMENTRY	0x80000000
 
+enum vm_entry_failure_code {
+	ENTRY_FAIL_DEFAULT		= 0,
+	ENTRY_FAIL_PDPTE		= 2,
+	ENTRY_FAIL_NMI			= 3,
+	ENTRY_FAIL_VMCS_LINK_PTR	= 4,
+};
+
 enum vmcs_field {
 	VIRTUAL_PROCESSOR_ID		= 0x00000000,
 	POSTED_INTR_NV			= 0x00000002,
diff --git a/tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c b/tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c
new file mode 100644
index 000000000000..81aa6477ae55
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/gfn_to_hva_cache_test.c
@@ -0,0 +1,217 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026, Google LLC.
+ *
+ * Verify that a failed kvm_gfn_to_hva_cache_init() leaves the previously
+ * initialized cache intact.
+ */
+#include <errno.h>
+#include <linux/kvm.h>
+
+#include "apic.h"
+#include "kvm_test_harness.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "vmx.h"
+
+#define VAPIC_TPR_INITIAL	0x50
+#define VAPIC_TPR_UPDATED	0x60
+#define VAPIC_TPR_FROM_GUEST	0x80
+
+static void vapic_guest_code(u32 *vapic_gva)
+{
+	cli();
+	xapic_enable();
+	GUEST_SYNC(1);
+
+	/* Verify initial sync_to_vapic() populated the guest VAPIC word. */
+	GUEST_ASSERT_EQ(READ_ONCE(*vapic_gva), VAPIC_TPR_INITIAL);
+	GUEST_SYNC(2);
+
+	/*
+	 * After a failed KVM_SET_VAPIC_ADDR, the old vapic_cache must still
+	 * work in both directions (sync_to_vapic and sync_from_vapic).
+	 */
+	GUEST_ASSERT_EQ(READ_ONCE(*vapic_gva), VAPIC_TPR_UPDATED);
+	WRITE_ONCE(*vapic_gva, VAPIC_TPR_FROM_GUEST);
+	GUEST_DONE();
+}
+
+static void vcpu_set_lapic_tpr(struct kvm_vcpu *vcpu, u32 tpr)
+{
+	struct kvm_lapic_state lapic;
+
+	vcpu_ioctl(vcpu, KVM_GET_LAPIC, &lapic);
+	*((u32 *)&lapic.regs[APIC_TASKPRI]) = tpr;
+	vcpu_ioctl(vcpu, KVM_SET_LAPIC, &lapic);
+}
+
+static u32 vcpu_get_lapic_tpr(struct kvm_vcpu *vcpu)
+{
+	struct kvm_lapic_state lapic;
+
+	vcpu_ioctl(vcpu, KVM_GET_LAPIC, &lapic);
+	return *((u32 *)&lapic.regs[APIC_TASKPRI]);
+}
+
+static void run_until_sync(struct kvm_vcpu *vcpu, uint64_t expected_stage)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	case UCALL_SYNC:
+		TEST_ASSERT_EQ(uc.args[1], expected_stage);
+		return;
+	default:
+		TEST_FAIL("Unexpected ucall %lu (expected UCALL_SYNC %lu)",
+			  uc.cmd, expected_stage);
+	}
+}
+
+static void run_until_done(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	case UCALL_DONE:
+		return;
+	default:
+		TEST_FAIL("Unexpected ucall %lu (expected UCALL_DONE)", uc.cmd);
+	}
+}
+
+static void l2_vmx_guest_code(void)
+{
+	vmcall();
+	vmcall();
+}
+
+static void l1_vmx_guest_code(struct vmx_pages *vmx_pages, gpa_t unbacked_gpa)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_vmx_guest_code);
+
+	/*
+	 * load_vmcs() marks shadow_vmcs as a shadow VMCS (bit 31), which is
+	 * only accepted when SECONDARY_EXEC_SHADOW_VMCS is enabled. Clear
+	 * bit 31 so shadow_vmcs_gpa is a valid VMCS link pointer on any VMX
+	 * host regardless of shadow VMCS support.
+	 */
+	*(u32 *)vmx_pages->shadow_vmcs = vmcs_revision();
+	vmwrite(VMCS_LINK_POINTER, vmx_pages->shadow_vmcs_gpa);
+
+	/* Populate shadow_vmcs12_cache with the valid VMCS link pointer. */
+	vmlaunch();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+	vmwrite(GUEST_RIP, vmread(GUEST_RIP) + vmread(VM_EXIT_INSTRUCTION_LEN));
+
+	/*
+	 * Try to resume L2 with an unbacked VMCS link pointer. This fails
+	 * kvm_gfn_to_hva_cache_init() in nested_vmx_check_vmcs_link_ptr().
+	 */
+	vmwrite(VMCS_LINK_POINTER, unbacked_gpa);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON),
+			EXIT_REASON_FAILED_VMENTRY | EXIT_REASON_INVALID_STATE);
+	GUEST_ASSERT_EQ(vmread(EXIT_QUALIFICATION), ENTRY_FAIL_VMCS_LINK_PTR);
+
+	/*
+	 * Restore the original valid VMCS link pointer. Because ghc->gpa
+	 * still equals shadow_vmcs_gpa, nested_vmx_check_vmcs_link_ptr() will
+	 * skip re-init and fail if the failed init corrupted the cache.
+	 */
+	vmwrite(VMCS_LINK_POINTER, vmx_pages->shadow_vmcs_gpa);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+
+	GUEST_DONE();
+}
+
+KVM_ONE_VCPU_TEST_SUITE(gfn_to_hva_cache);
+
+TEST_F(gfn_to_hva_cache, vapic)
+{
+	struct kvm_vcpu *vcpu = self->vcpu;
+	struct kvm_vm *vm = vcpu->vm;
+	struct kvm_vapic_addr va = {};
+	gva_t vapic_gva;
+	gpa_t unbacked_gpa;
+	u32 *vapic_hva;
+	int ret;
+
+	if (!kvm_has_cap(KVM_CAP_VAPIC))
+		SKIP(return, "KVM_CAP_VAPIC not supported");
+
+	vcpu_arch_set_entry_point(vcpu, vapic_guest_code);
+	virt_pg_map(vm, APIC_DEFAULT_GPA, APIC_DEFAULT_GPA);
+
+	vapic_gva = vm_alloc_page(vm);
+	vapic_hva = addr_gva2hva(vm, vapic_gva);
+	*vapic_hva = 0;
+
+	unbacked_gpa = (vm->max_gfn - 1) << vm->page_shift;
+	vcpu_args_set(vcpu, 1, vapic_gva);
+
+	/* Let the guest enable xAPIC so kvm_lapic_enabled() is true. */
+	run_until_sync(vcpu, 1);
+
+	va.vapic_addr = addr_gva2gpa(vm, vapic_gva);
+	vcpu_ioctl(vcpu, KVM_SET_VAPIC_ADDR, &va);
+	vcpu_set_lapic_tpr(vcpu, VAPIC_TPR_INITIAL);
+
+	/* Baseline: verify VAPIC sync works before the failed re-init. */
+	run_until_sync(vcpu, 2);
+
+	/* Attempt to re-init vapic_cache with an unbacked GPA; must fail. */
+	va.vapic_addr = unbacked_gpa;
+	ret = __vcpu_ioctl(vcpu, KVM_SET_VAPIC_ADDR, &va);
+	TEST_ASSERT(ret == -1 && errno == EINVAL,
+		    "KVM_SET_VAPIC_ADDR with unbacked GPA returned %d (errno %d)",
+		    ret, errno);
+
+	/*
+	 * Clear the guest word, change TPR, and re-enter the guest. If the
+	 * failed re-init corrupted vapic_cache, sync_to_vapic() will fail and
+	 * the guest will still observe 0 instead of VAPIC_TPR_UPDATED.
+	 */
+	*vapic_hva = 0;
+	vcpu_set_lapic_tpr(vcpu, VAPIC_TPR_UPDATED);
+	run_until_done(vcpu);
+
+	TEST_ASSERT_EQ(vcpu_get_lapic_tpr(vcpu), VAPIC_TPR_FROM_GUEST);
+}
+
+TEST_F(gfn_to_hva_cache, vmx_link_ptr)
+{
+	struct kvm_vcpu *vcpu = self->vcpu;
+	struct kvm_vm *vm = vcpu->vm;
+	gva_t vmx_pages_gva;
+	gpa_t unbacked_gpa;
+
+	if (!kvm_cpu_has(X86_FEATURE_VMX))
+		SKIP(return, "VMX not supported");
+
+	vcpu_arch_set_entry_point(vcpu, l1_vmx_guest_code);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	unbacked_gpa = (vm->max_gfn - 1) << vm->page_shift;
+	vcpu_args_set(vcpu, 2, vmx_pages_gva, unbacked_gpa);
+
+	run_until_done(vcpu);
+}
+
+int main(int argc, char *argv[])
+{
+	return test_harness_run(argc, argv);
+}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

