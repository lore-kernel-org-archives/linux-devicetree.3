Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845734;
	b=QieMC1f/TRowh/vnJDA8vdHKZSK1N/me1noSi8hxM6/DIGYmlzlkdP20hz2khNiJrw1c
	 OBbxjXZJU7RMRANvP/zJenCgwZMlBdxOWBE5IalId91UdN8v42SN1jbT0SHHXqKrMqmIl
	 Gq+yMlEr9HZoO4InxtYMTVcukUccac7nALcGx2I72FsPsScuo0AWB4yfdnlpbUegL9CoG
	 yHMAD2f9Ywvu6DcQWQ3gFryEl1sAfRIFcN+7U/giIQEJhSx7ivRFwwoABkiZRSgG8xKrE
	 xELmPMPkeVRCA9yBdP7FxdyQkdyr+Gs6YpJF0Q3KpA03VTH7B9YyVnRu3itqgME8vrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
	b=mT1wC5StKr/CLp7nPwBB8MXYt7892BPRJHhwOf/lt3PhXjUUY/bg+xm7FUT7hb06em4Q
	 wzM2notu+svQY2WxetmjOEogpqR65MSOQxZtmuso4yHBXTvpaHTbiON6vq8pCIzi3XDjg
	 6EUaKWJeqslrX4x+AJJ9rVtB6Sbu5oGvORQHkRAFw7UEBN5+7IBDOn8mrzLB0f/oYbzCp
	 8X0nCxsIbbuDndrKk0FkxxEAcD29lofYz59mRo/Y5eXbxAra/zuk+XKu6oDn4Ke86FbIx
	 pvXRhUuWeW6PwHgbEXwK5WB/wFtLteqMWM0TX1dTuVzQWB13gHzXnqoboY/XIsqgMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F07606A684
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F07606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c565597922so188509e87.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845732; x=1798450532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=YLUndYoGaTbS57bJ+TGBhiCg+gtvhAKOVHiZWS4It3Q8ISFSKW7t4MszX5az5B7joF
         6Ho77lRW3S3dEHxYuAblahRm9+0WcYSneJOl9X69iCl5GkDYGE6kSV25iK6X5uvO8Rol
         iE5XSn/bmq4kUIsqdyNEcWVcKHVkGDbNe+lAcoDAlQ88GcyZpwY76ldC/bxh3imp/H0G
         QYW4qkk+zkKgUbuk3N5pc1oBlVosJ1QRJYWm9V0cqHucvCx0VisXTb+RTH2P536SZiR4
         vUFP09VWQJfaiG3ZqoKXnCnbmrpvjM+DgLIVD60U/1HHGomHwM1em5baGyfvGdxv03Xk
         XH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845732; x=1798450532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=lng+5ncCm/yD8dtZa7uD3u/nPPLFILFVRkipBef3pCPt5GQI28vZLtSVN/xhTdLJWX
         Pofz5WNI02LYa9ImI0A+HU85b7kfieIbhCfmukKrXkQvWoXTmUO6OUKn9gCqQMcsGUY0
         T6F7LUI5yD21+Ca7IduOp8pNqi/rJ7sGcZ3fCnoGVpbM+egBBCWLidv4GA+h4PHKLsCl
         LBYDQGnuO38cCayoSTAbua0wkl1YYpPEsWF7OraNfK2LZgEMju2pptETpvhw2URquuuD
         qlUXudquYiMxbazXRkuIUns9zCRV5TTzM3erIDaTB9eALJuVZF6BPUpYUx9OgBSV+Fug
         M8kA==
X-Forwarded-Encrypted: i=1; AL+hErGUOAj1ekY/5oWStChGzeb04j/wcvk5gBGiZh5vtxMlQnIS7UHN2ln2SV5H5tPPsTqWIRQrdc8uTYl4@vger.kernel.org
X-Gm-Message-State: AB4q+uEXuZwOPlgQngFly/YTrcRUM1AbE/3/rVbVpu9f0q7IdXzcmTTe
	A6xE3gdJn8TRfpEZmgDPZvbKZXD6BThU16hNST6opv5bLT17/vFG2PGf
X-Gm-Gg: AZFdTZcHZS8DDauQtSSqY+T5zr3h6SJs7woOz4WsutkIlF9EhmEg8xNxeOfKXw31hRT
	j8E/W4aiQxaPl0zrMbI8q1h3mUwDEZkE+baqIjHjk70ajU9rfTie8WSjtm5GNz/jIJcmznSJrrS
	1qXjQ275Ax26tiN7RCawGv8ux16NIHDHwaIEb4Qp6Ri+RsGNez9E2uemeDYW+2vTYmy1tAhqghw
	AnfQLdbTso6Nh1kU0lReagEPyKjGF+OXtQ0/TQTrDiiOzt5hX0Oo8kuMYKsrZNXrkko18Z4EsVo
	UqbTHFq9x/6LXUQKKsucHBvYqllDq93UmI/Faz71uHmAKF77qcadj8Bl1aVhH0wSWQ9+BFPdPem
	Jptu7mgzencw3hsO1z45ePOUoBbqCIkZr8eM0lJwoUoAJam+o9iT+KidWuxgHMGbtLK95nS8x7u
	jx/l2nu+B552VEzie3IoWDbUTG30acxEakoshLivirApcExWEBe+5bkrs1FY/EdSBM/g8Ci1sZD
	lwtguxNmLt4GGj31HFMkJ31+ErspEi75KJ6dFwYwNt+ulD80w+5NNjHOmOCm25yF1f29QfHRawv
	GfM6K9Dm/i0+/I0BFbM/P4B9zU6xLWWpG78tilbhA/p6+2qqFEfJgfzYi/wRp0k62aaakAIiWxD
	wXdFE36IJ03k3fxvyC78+Qci9WBf6H21s+J2VOvq8bOZ9DDZFZBmSEbHdOHRo7t9jG7yZPAPvht
	+DZtaFbPvWJH4ZjSyppumcuKOofLqcFPjrUFtIk7C6fXAnDwBLFWDZMA==
X-Received: by 2002:ac2:5f02:0:b0:5c5:80ab:f508 with SMTP id 2adb3069b0e04-5c580abf564mr1104464e87.30.1797845731888;
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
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
Subject: [PATCH 1/3] usb: typec: qcom: gen1: Report a partner attached before toggling
Date: Mon, 21 Dec 2026 11:35:18 +0200
Message-ID: <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

gen1_typec_start_toggling() disables the Type-C block and enables it
again, but a PM660 that sees a partner across that keeps CC_ATTACHED and
raises no interrupt. If TCPM already saw that CC while it was not
toggling, it then waits in TOGGLING for an event that never comes: no
partner and no PD contract until the cable is replugged.

This happens when the port is registered with a cable plugged in and
the CC comes back during the port reset, for example because the
charger driver, which probes right after the port, rewrites the power
role command bits. On a Mi 9 SE it happened on both reloads of the
driver with a USB cable attached.

Read TYPEC_STATUS_4 after enabling the block and call tcpm_cc_change()
when a partner is already attached.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
The change from my 19 Dec reply to 06/12, as a patch.

 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
-- 
2.53.0

