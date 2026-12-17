Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499044;
	b=W6FoABoM10hwpRDbMTL7wXyjO0PTJ5ZFKpjHkWDZRH2sVwDZ7i5ax386INTWXdbsgqsu
	 Dod0KiP8pyYVnddKLBUcgfftyVmjnChWjJECsriFaMv0AlW8+V74lnbhQ2mdz9d2Ul9eH
	 +/L4hzebMr9D5cKu7EQX9wc1YLY7G1L04ioKkgSVggW/dLNYAvICwG530+mQLeJ090dO+
	 U2r6Zb52h0LnmjmMocE7MQHsn53cKGL55QUxv2GXGiPsHm7XXuAwXAykMNk627Dl1hiuL
	 gdEL3w63Q67NAWjrpxiUjA/g7QTR5dq8ot/umpng3H/rpmbiYRiMmWHtdOJcltdbedg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0/TxWZgbqwnrVVDHjMdeXUuG1MiunzeOum2j2I8Y6DE=;
	b=T6ZewzAijmwxaKB62hqG0NWPR1shsae+7YGmM20jvUTx1Ug5NoYMuV1O7BcxsqneWyo/
	 YUYPwPVFK8fud6CmqTgNn09eG4+3C19R4OLyMbSFMRhAomNfD8Y9x0BYfpZvZziGHVChe
	 Cq69jwpQQa7fUNEaKElnVzHMtdGIj11XJG1IcNP8Bi5dV8K/dIfevvn4nvab1iobou7U5
	 t8G+4My+q4zjfV3c4ixUiQkVRJ60eb124ZeTFy/8EwbTQKL9Mki9mOqkmLeslUN61sf1Z
	 hpPUxYJU6BIAwdAFz9ZeAd6yDy1c3iSo8F8sxkaQMxla+EfbhCu4NTLGzrdIfm4EFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tWrl5Ypk;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA5E606A6BB
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA5E606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tWrl5Ypk
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so506323a12.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499042; x=1798103842; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/TxWZgbqwnrVVDHjMdeXUuG1MiunzeOum2j2I8Y6DE=;
        b=tWrl5YpksAxheP/h930wGiRNw/PfcSkaBm1TMo854NlbFcKn99cMuhXunpLong/qBt
         1qXn0XooKUanGJgPMIJ9iXBctM/xX5+X4d57gjLZQftTzyZcmAcG1ES4z5RaXA1z4ZSF
         cwtofV6NiRF7uVaWiBnOkSLCuhFNalJTl+f8HO9pWslGI7DQr2PNkgOZ8ir5w7CJdMYk
         2Iw3Mz8+yOqaQIpMJpv/1ERH1ppud/XNk3eavaDDn4GWfsA8CtlKBuef23oom79cm7GW
         uRXkLP6M2q24bZWhH7+bJ6QQDz9h6PE8rlVahA8CkGFTT9v4XkHvSwzRhLi71VS/myD9
         ZsJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499042; x=1798103842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/TxWZgbqwnrVVDHjMdeXUuG1MiunzeOum2j2I8Y6DE=;
        b=IAd2HP/scQEMpLuo4Z6PRJRWon5PGz7wO8nsHA4bJYlzLzfle8T6roegubgNqCjpiC
         krx2+0Z1DZRLW/+Yz8/BcXPQKREetQDWM2pHLlRPdRBk09oZScnuwSoN01pd7bJhVEBe
         oWU0e8QjUFREIT+aXciLizpykeleOUr/WiRCcM9wKJ0x0i6b6fkRbsSwF9Ly6f/v/TbR
         KwyX8ZIUKh7Hi2u/+Y2qwCbi32AikdXB6Op8nE/IWJUalVaf28vGgh26FLlYhI3WR9YN
         GJDBo6rBQqa+81OkcuGtk0EJffir7hpSCeUP8/ZFySVN765W+QO3Uhxs5azconVe+BKU
         F9FA==
X-Forwarded-Encrypted: i=1; AL+hErFd2wPBqtU8tVI82ZFMhk49432OWPQu2oN+reB8bxqfxnR3TLYcmznHPM+tjjo6DXLFM9yo7Ljb443W@vger.kernel.org
X-Gm-Message-State: AB4q+uHjsEWzvzBe/DE12ywZwvG1xKnwI+y+iVLoduEFZZXaSzzg7PjN
	sT//8kKlgkMBIomNEH5dycY4I+V8+t/KQu/8ABEnx3Dk8zZEcL6g4L5Zx6izm3KygaWy8AfWqnq
	9CoiMbns=
X-Gm-Gg: AZFdTZc/4BwwzUPGS6wuKS3th6MwE0uIHjt/xaULCjl6SXTcw//6gsID48NWsTZLbRZ
	KGiOi2x9cEAWgFu+SnbTFSX986I2YPv10o8qJMdy3KZIQrd5toX0XpF/U4K1DRy++CjUYaoTNL2
	gg8L/veyGn44boWoT9g05/zErhgWzYiR3nuJ3nlr/I12dDKgXFiV7afbl/yVEz8RT8V85Phmnj8
	v7AzNncnTdLTN0AvsrxvWUpgS1jr1MBaY5epetofRTVaXVy7yvs6lyzdEaYSVDvjjQpSGQOPDOE
	iyMAW/lnqX3HGoiy92VGIBg5x1dM2g/i6w46pK3wwA3pa80LlBl8S0b1nNqnLcCYzper7zEdY4W
	svIdz9M4sVxhMfVXgSjVaIb+FUOfeELoXvf/FFSd/bXD2j5h6BXyH5Ha6TxL429Fj3LzyNKVxwr
	8xS0TcCB0030Zapz/Ivwd5goVcjMp57GhuNfC9/ymKOOyIJ/Bbsr18gSO4ax3YJTjORSsSerM1q
	svX7uKOzHWZQ09bedar1aBmy5EaN96KxcyTCUUB41f4LkoYaybwkSW/1Je9O6gU10k3jM+hWarm
	YxvhJAPQIkYKr/9sRw/Kv+J5Ga7qHIF1/wchogR9xymR7TsQVZGshqOLRxXr3DOQYfKBlvCPbtK
	WyWOSijbu
X-Received: by 2002:a05:6402:4598:b0:6c4:3497:40e0 with SMTP id 4fb4d7f45d1cf-6cb36342160mr605061a12.27.1797499041701;
        Thu, 17 Dec 2026 01:17:21 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:21 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:24 +0100
Subject: [PATCH v2 3/3] clocksource/drivers/arm_arch_timer: Allow ARMv7
 timer without interrupt
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-3-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

On Qualcomm MDM9607 the architected timer is present in the ARM Cortex-A7
CPU core, but testing shows no corresponding timer interrupt at the GIC.
The vendor software uses the memory-mapped architected timer for
interrupts and does not describe the per-core timer.

The architected timer itself is functional (CNTV_CTL has ISTATUS asserted
when the timer condition triggers), but it cannot be used as clock-event
device without an IRQ at the GIC.

Nevertheless, allowing the timer to operate in "counter-only" mode without
interrupt has multiple advantages for Linux:

 1. Calibrating the delay loop during early boot requires a timer
    interrupt, but the memory-mapped architected timer on MDM9607 that
    provides the interrupt is probed too late. With the CP15 timer
    available as counter, the calibration is skipped and the counter is
    used as delay timer.

 2. Userspace programs can access the counter directly through the vDSO.

 3. Event stream generation can be enabled for periodically waking up CPUs
    from WFE loops.

Refactor the driver and add checks where necessary to allow operation
without interrupt. Register the clocksource, but skip per-CPU clock event
setup. Keep the CPU hotplug and power-management setup for counter access
and event stream support.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/clocksource/arm_arch_timer.c | 75 ++++++++++++++++++++++++------------
 1 file changed, 51 insertions(+), 24 deletions(-)

diff --git a/drivers/clocksource/arm_arch_timer.c b/drivers/clocksource/arm_arch_timer.c
index cc9a8b399004..f5e4d30ca6b4 100644
--- a/drivers/clocksource/arm_arch_timer.c
+++ b/drivers/clocksource/arm_arch_timer.c
@@ -52,6 +52,7 @@ static const char *arch_timer_ppi_names[ARCH_TIMER_MAX_TIMER_PPI] = {
 };
 
 static struct clock_event_device __percpu *arch_timer_evt;
+static bool arch_timer_probed __initdata;
 
 static enum arch_timer_ppi_nr arch_timer_uses_ppi __ro_after_init = ARCH_TIMER_VIRT_PPI;
 static bool arch_timer_c3stop __ro_after_init;
@@ -766,7 +767,7 @@ static int arch_timer_evtstrm_dying_cpu(unsigned int cpu)
 
 static int __init arch_timer_evtstrm_register(void)
 {
-	if (!arch_timer_evt || !evtstrm_enable)
+	if (!arch_timer_probed || !evtstrm_enable)
 		return 0;
 
 	return cpuhp_setup_state(CPUHP_AP_ARM_ARCH_TIMER_EVTSTRM_STARTING,
@@ -820,7 +821,7 @@ static u32 check_ppi_trigger(int irq)
 	return flags;
 }
 
-static int arch_timer_starting_cpu(unsigned int cpu)
+static void arch_timer_setup_irq(void)
 {
 	struct clock_event_device *clk = this_cpu_ptr(arch_timer_evt);
 	u32 flags;
@@ -835,6 +836,12 @@ static int arch_timer_starting_cpu(unsigned int cpu)
 		enable_percpu_irq(arch_timer_ppi[ARCH_TIMER_PHYS_NONSECURE_PPI],
 				  flags);
 	}
+}
+
+static int arch_timer_starting_cpu(unsigned int cpu)
+{
+	if (arch_timer_evt)
+		arch_timer_setup_irq();
 
 	arch_counter_set_user_access();
 
@@ -958,9 +965,8 @@ static void arch_timer_stop(struct clock_event_device *clk)
 
 static int arch_timer_dying_cpu(unsigned int cpu)
 {
-	struct clock_event_device *clk = this_cpu_ptr(arch_timer_evt);
-
-	arch_timer_stop(clk);
+	if (arch_timer_evt)
+		arch_timer_stop(this_cpu_ptr(arch_timer_evt));
 	return 0;
 }
 
@@ -1007,6 +1013,24 @@ static void __init arch_timer_cpu_pm_deinit(void)
 }
 #endif
 
+static int __init arch_timer_setup_pm(void)
+{
+	int err;
+
+	err = arch_timer_cpu_pm_init();
+	if (err)
+		return err;
+
+	/* Register and immediately configure the timer on the boot CPU */
+	err = cpuhp_setup_state(CPUHP_AP_ARM_ARCH_TIMER_STARTING,
+				"clockevents/arm/arch_timer:starting",
+				arch_timer_starting_cpu, arch_timer_dying_cpu);
+	if (err)
+		arch_timer_cpu_pm_deinit();
+
+	return err;
+}
+
 static int __init arch_timer_register(void)
 {
 	int err;
@@ -1051,21 +1075,12 @@ static int __init arch_timer_register(void)
 		goto out_free;
 	}
 
-	err = arch_timer_cpu_pm_init();
+	err = arch_timer_setup_pm();
 	if (err)
 		goto out_unreg_notify;
 
-	/* Register and immediately configure the timer on the boot CPU */
-	err = cpuhp_setup_state(CPUHP_AP_ARM_ARCH_TIMER_STARTING,
-				"clockevents/arm/arch_timer:starting",
-				arch_timer_starting_cpu, arch_timer_dying_cpu);
-	if (err)
-		goto out_unreg_cpupm;
 	return 0;
 
-out_unreg_cpupm:
-	arch_timer_cpu_pm_deinit();
-
 out_unreg_notify:
 	free_percpu_irq(arch_timer_ppi[arch_timer_uses_ppi], arch_timer_evt);
 	if (arch_timer_has_nonsecure_ppi())
@@ -1081,6 +1096,7 @@ static int __init arch_timer_register(void)
 
 static int __init arch_timer_common_init(void)
 {
+	arch_timer_probed = true;
 	arch_timer_banner();
 	arch_counter_register();
 	return arch_timer_arch_init();
@@ -1109,6 +1125,8 @@ static bool __init has_broken_el2_vtimer(void)
 
 /**
  * arch_timer_select_ppi() - Select suitable PPI for the current system.
+ * @counter_only: True if the result is only used to select which counter
+ *                register to access.
  *
  * On AArch32, if HYP mode is available, we know that the physical
  * timer has been configured to be accessible from PL1. Use it, so
@@ -1129,7 +1147,7 @@ static bool __init has_broken_el2_vtimer(void)
  *
  * Return: a suitable PPI type for the current system.
  */
-static enum arch_timer_ppi_nr __init arch_timer_select_ppi(void)
+static enum arch_timer_ppi_nr __init arch_timer_select_ppi(bool counter_only)
 {
 	if (is_kernel_in_hyp_mode()) {
 		if (arch_timer_ppi[ARCH_TIMER_HYP_VIRT_PPI] &&
@@ -1140,7 +1158,8 @@ static enum arch_timer_ppi_nr __init arch_timer_select_ppi(void)
 		return ARCH_TIMER_HYP_PPI;
 	}
 
-	if (!is_hyp_mode_available() && arch_timer_ppi[ARCH_TIMER_VIRT_PPI])
+	if (!is_hyp_mode_available() &&
+	    (arch_timer_ppi[ARCH_TIMER_VIRT_PPI] || counter_only))
 		return ARCH_TIMER_VIRT_PPI;
 
 	if (IS_ENABLED(CONFIG_ARM64))
@@ -1158,15 +1177,18 @@ static void __init arch_timer_populate_kvm_info(void)
 
 static int __init arch_timer_of_init(struct device_node *np)
 {
+	bool counter_only, has_names;
 	int i, irq, ret;
 	u32 rate;
-	bool has_names;
 
-	if (arch_timer_evt) {
+	if (arch_timer_probed) {
 		pr_warn("multiple nodes in dt, skipping\n");
 		return 0;
 	}
 
+	counter_only = IS_ENABLED(CONFIG_ARM) &&
+		       !of_property_present(np, "interrupts") &&
+		       !of_property_present(np, "interrupts-extended");
 	has_names = of_property_present(np, "interrupt-names");
 
 	for (i = ARCH_TIMER_PHYS_SECURE_PPI; i < ARCH_TIMER_MAX_TIMER_PPI; i++) {
@@ -1196,9 +1218,9 @@ static int __init arch_timer_of_init(struct device_node *np)
 	    of_property_read_bool(np, "arm,cpu-registers-not-fw-configured"))
 		arch_timer_uses_ppi = ARCH_TIMER_PHYS_SECURE_PPI;
 	else
-		arch_timer_uses_ppi = arch_timer_select_ppi();
+		arch_timer_uses_ppi = arch_timer_select_ppi(counter_only);
 
-	if (!arch_timer_ppi[arch_timer_uses_ppi]) {
+	if (!counter_only && !arch_timer_ppi[arch_timer_uses_ppi]) {
 		pr_err("No interrupt available, giving up\n");
 		return -EINVAL;
 	}
@@ -1207,7 +1229,12 @@ static int __init arch_timer_of_init(struct device_node *np)
 	arch_counter_suspend_stop = of_property_read_bool(np,
 							 "arm,no-tick-in-suspend");
 
-	ret = arch_timer_register();
+	if (!counter_only) {
+		ret = arch_timer_register();
+	} else {
+		pr_warn("No interrupt available, registering clocksource only\n");
+		ret = arch_timer_setup_pm();
+	}
 	if (ret)
 		return ret;
 
@@ -1221,7 +1248,7 @@ static int __init arch_timer_acpi_init(struct acpi_table_header *table)
 {
 	int ret;
 
-	if (arch_timer_evt) {
+	if (arch_timer_probed) {
 		pr_warn("already initialized, skipping\n");
 		return -EINVAL;
 	}
@@ -1247,7 +1274,7 @@ static int __init arch_timer_acpi_init(struct acpi_table_header *table)
 		return ret;
 	}
 
-	arch_timer_uses_ppi = arch_timer_select_ppi();
+	arch_timer_uses_ppi = arch_timer_select_ppi(false);
 	if (!arch_timer_ppi[arch_timer_uses_ppi]) {
 		pr_err("No interrupt available, giving up\n");
 		return -EINVAL;

-- 
2.54.0

