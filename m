Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845737;
	b=JjeW3rXQe65ijnJDY+UL8OWi7Yml4A1LbsyXVsQcadPlq08Hqcnav7PHYlzww39+htjX
	 rUQcQfDr5kVht+qwT/GdrB3HwQH+pz7Fh69e3/eBux8QUhTFwRYHfbhX/TUrimRB6NKHT
	 pwe6FQQ4TH1gC0gnwroL9iiYum99NMkB6R4mc8VyNAXEGqCKO7gYOqz6G/ERpP5g3BNY/
	 7dL+XB7uHAHL4mM8SCLxEjyS5DhMBUzVqbn4XZqB19syBoTyiIOL3e87+ZEknLq3CVnXH
	 E8e8WkpO7gQGzs5KXkJX8C4fmwvTBOF//J6ar7kNpHaANtgj2wy4NxnCv5Etg5jjisQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
	b=wWmc46NnX1s0KzVWPSoPDwdDPsq1SPZCImhueeUElVAb8X39D6+kD3hNsUUteeviJgkv
	 FZvP9JjPTKMCV+1xm5FdL6XuA/PBjEdka/rOLeQOq69hZp4u3ku7rVEY/cKBzs9BxteAM
	 YXMe+wh3JUy90mURSeAS4yYn7Qm6BJYyzoxjcInsmVWbQtgNbZq79kvmPlE072Xo0keqi
	 Bx9nR8qe3ldX/iscvvPcfI1v0JPFObtKLHXcyND1Wz764VXH7lmDUzZWEbZ4k+CsbLLa6
	 sL+AVsMXry18PT9Dz0+iKx7F000nliAqiy4FOen+3RlMY4yUHRwNprIHO9wYWrDOxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62164606A6A6
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62164606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso6923681fa.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845735; x=1798450535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=UO3tTyw18fU5nkWJIZtmh+QpZ3DGTpENnD04uC6aWVHkC17VEI7+vhjx/NyxbHYIk7
         j7zPHY3ST+P+Sqsx5prJ6RrF+dCA0WK8/Bnpz8AqKljGxL3xryOSUITGxaHkFkNdIij6
         4qM60L1uglvcFvPsptsdh65LwiB4vtOCzThhp6Lm7wpyBS2RiOyNg/i+5GDShH5VvsaC
         srr7Ntd68hIkNX2jYEddq1ns7gFJlkoag3hWnWF8z801HCF/f6AyJltuyc8PnfmiJJFI
         pVlcJk5068U6++PowKW3tsx22CZb+Sx+7iXjYWikEkuwajJKuqEHVsmGqXRieEcBEIaf
         QDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845735; x=1798450535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=2pLgaYrwRdwsC4UfuOStUtongGLZGfQVTAHPqXgh18dbHucBc9kGf8/D76ZPKm09IP
         12IHsWsh8KachjRMvgzE4EdkRaolEunY82lnTa/I0Fop19QDwVVnsj1od0EOvYlj0M+e
         CYtZH9nEqS+HS4jZWju92TeaDlgLnRoxUNtPDcnZ89ZeKRsYnw7o8jI5B1tyBQTjrsq9
         eGgH3BjrZH5XJjL6F4Bn7Qvx5YIFQUPclr6YNwE3lnDVnKhmD0MDJGTqz1t8QcJxGfVF
         H+mC+nq7o/Ngbu9XsPSjkaoNO9hJHSt7dOQRWZ/hHguLriY3cCKfTcJL0faim8fvTW0R
         V8GQ==
X-Forwarded-Encrypted: i=1; AL+hErHeTNmNEao5MERA/hE3+r1e2h3Vrt+4wNUPCIpzjdpTPGMNq2RZg7kRDyD1HgBD4V0pKxHEujVc0KME@vger.kernel.org
X-Gm-Message-State: AB4q+uH958AAU3cu8vlEwbD5vlSuHyZ9rUpLaoi1a27bkL/iDXd+84Sh
	d6JI8mSfMjQWBG/E9bkb0A4ggl53//jJAi5VGXq+AGiZya0XOQzVfa8v
X-Gm-Gg: AZFdTZeep7sOgZTktl6Glwn29Ii2Dooysd3H6P1X0lkNXVvhX+i2LkWLOkjCaCvM8KU
	6B2FQReo+0nO+Dq+1UmUaVP9mPmN7DNnG4JBcO5kyi9qEXUrYxzwewDdtFViexKE4ia3o5zWrH/
	/HGPuA5e+rnL6qgP+8V6qizHUPJpeam1N58r035KofNkTLK2WN9NQHFZrTuHTtz1vALCn9xAO0P
	C7PlxtPmScY6U6Mpi/kFmxCJzZNAh/c+KTNTCN4S/xvZGf3jMrwal5saG08hISnEyC9UUiRr3VV
	dHLi6/r9w5qB68vEMsd9sBIsxrWT7vSg9ZxX8IyWGE1+oyQHeD7jPzScjdkVC3zUVUGVH0z761j
	rqVRMpif1UNEZzTqhvqe9eIH8tTdEra5XmVPtJPfqmc0CT/3DHgej6E2R5NNNefC0SOc1W7JMsQ
	j181KWbyHBElyw8SWAuIk83eh5o+ydmY8Bsc+/kyFAscb1B8YyCvJEku0258+hCTi4Il0q8NJBy
	hFcJkG8Buarimpc2uYcRQKvhs7EY73QN542urZLnwV+fLFdB5B2+eep4niQAmhGIpZwJBLiNuc6
	h6+qEMLIuxNgoRORIbP2Nz6CSOpm2nfFSCCmv44Pj4ohCe8ZEmMqYgIXEjXrlkvPYZDR5ySZ7Ie
	UtILMalwiqPsMnbQ5pWnTIUjOrLS7T8uS6+P04zlb0T+mISUUECpCQmw8ujpPzKYFgC4wwazFdK
	iPKbJSqjctj6X9Be7tueyCblaCYi/Paca+wM8pkcrG65nmCrjWeQkV
X-Received: by 2002:a05:651c:a336:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3be7e60ce34mr15145491fa.26.1797845734401;
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 3/3] usb: typec: qcom: gen1: Use the 20 ms hardware tCCDebounce
Date: Mon, 21 Dec 2026 11:35:20 +0200
Message-ID: <20261221093520.3310571-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The gen1 Type-C block reports an attach after 120 ms of stable CC by
default. In TryWait.SRC TCPM waits only tDRPTry (100 ms) for Rd, so a
sink is reported too late and TCPM goes back to toggling instead of
attaching.

TCPM debounces CC itself. Select the 20 ms hardware debounce, which
the downstream driver uses during power role swaps.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on top of RFC 06/12 on the Xiaomi Mi 9 SE (PM660), connector
with power-role "dual" and try-power-role "sink", with a bus-powered
USB-C hub (Rd only). Attach report to VBUS on:

  06/12 + 1/3          1.0 s   TryWait.SRC times out, second toggle
  + 3/3 only           0.95 s  PMIC leaves DFP mode in TryWait.SRC
  + 2/3 only           0.63 s  attach reported after tDRPTry
  + 2/3 and 3/3        0.54 s  hub reported 41 ms into TryWait.SRC

Charger hand-over behind the hub and a PC port (sink) work as before.
Not tested with a dual-role partner.

 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 9f473175b100..8c722ae9a406 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -76,6 +76,9 @@
 #define TM_IO_DTEST4_SEL				0xe9
 #define PBS_CRUDE_SENSOR_ENABLE				0xa5
 
+#define MISC_CFG_REG					0x52
+#define  TCC_DEBOUNCE_20MS				BIT(5)
+
 /* Interrupt numbers */
 #define PMIC_TYPEC_CHANGE_IRQ				0x0
 
@@ -515,6 +518,16 @@ static int gen1_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		return ret;
 
+	/*
+	 * TCPM debounces CC itself. With the default 120 ms hardware
+	 * tCCDebounce, an attach in TryWait.SRC is reported after tDRPTry.
+	 */
+	ret = regmap_update_bits(port->regmap, port->base +
+				 MISC_BASE_OFFSET + MISC_CFG_REG,
+				 TCC_DEBOUNCE_20MS, TCC_DEBOUNCE_20MS);
+	if (ret)
+		return ret;
+
 	/*
 	 * GEN1 exposes a single aggregate type-c-change interrupt, the
 	 * handler re-reads TYPEC_STATUS_4 to find out what changed.
-- 
2.53.0

