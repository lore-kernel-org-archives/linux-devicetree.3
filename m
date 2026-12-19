Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673831;
	b=qRoYN4TjrVRgMycHJz6ZyxSJWXR3TVrnuFi+olXWzvpjSPFyOtV/O6D55d6QsnRKAo/o
	 AWMDS3Hedzou+NymbdPBfnUsxI6Ps6pYWuz2vsgCc0HAfdjyK9pIqYOhLw0FTYe//x6gy
	 DZ5ZDpJylTCzoaLG5bXYeX47gdR8kQpSKuepVU8new12pXIz/y+oD3OuM1bUFckFlDABZ
	 hTuB7Ih53GmKUsj7t/DGRV3fnJZomdQQXyDPRHGa7j4UDcdnU83i4c0RS+b0/WsjCL0QE
	 KAR2zXlCN7xwJDPUWBXCaazn38wiebSOHGuk6qyMZb9cq15s9glz59fn/zXLmDJZlTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
	b=HoDKqNBl2Sed63BtZ08izuOpsbniQagK+UN3DeHMTCsUTf33+Lks5VBpPcwY/+qOtoqT
	 S9FYMAmY/8KQUzCt3pnffOCxElaot60yBDT8vI47ujDe3cjfUtQYR2WSh4ggq2+Q5OqRV
	 TcctlrKsZE1kyGqCHJYs/9jxPyqr+gn0zwmLLiFg2HMUrJJOPwmT8iMjlGpc88CXZsgaA
	 AvFdqZlJh4SThRjYL/OHoMCuQTUrxXQKQALgEqQIkDmVsf7WHCwX/Eb5pKFgOjG3mj764
	 7WCpOxO9ogntvYyM8/uLutJD5NPxVtkf+AQEQYyOUYj80ceneDfU+C/Aowun2GHrKUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEA4606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEA4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c565de2a18so1854075e87.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673829; x=1798278629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=KstvsiSfnQD4SnKzH9g9qO3l1LhrG9cts6rQmwmQ4HxJhiTTwHWXVRAotQkwrW7oR4
         qTqqBC2t4+dTA4ZOyXa9sF1NTrB/Dl3ksjQhWbwYab+vdqsYQ5nMbLu2gecxfH9Lr0Tg
         j8hxZTxOmcB44Q1EHf3pUU21tIl/bLtf6F1TaYo6Yv/kACk6Es6/IFt9tI3owV3nTwov
         StOGXNDF3OJeExFIHptWdEuwMLQzSW4ivBbrdRKJYNNb+WzSeXXQq1B9UL0npvchDgwa
         sLth65CV9la5At0gZ/EyO4myskH6ZIBnJT9dq688iTsYIY3+1gqGQzoTdEhR+GgozYZF
         U5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673829; x=1798278629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=BGD+RdyGIXklNiya2QElNikibk9EXLmhJzUs7cAlMLHWu42DVlyEtmLxdJpEmbeAQv
         LT1y3loWhrlLpPL3WJlSU/3ELOxPbwwGrOvckJsG7axX+iQKbAw17SX3hVicDgLYzigk
         JjA0L7JwkqDAgXLTRLLfGxcLRVC813BKcS8sEr+FqaPHInGk6ml4q1xbsFSnAdFYMFAw
         ndNpC1oclinhkOXPQqvABprwQ7HSVT/J1o1sDKgzwgImuB9anNnM+gMDJy2cS8lABBnz
         ZO3VLepxlpU332bHQfIk8y2iJ0MRg4i6bPgofPWk9S7sy5JFczU5DDyMIrYoQf/q8L+w
         k5Dg==
X-Forwarded-Encrypted: i=1; AL+hErF4VMhhwxUUKXzoGb0W7p8fE6YwXlHZMyl+bmPKwvr4Zecj2p71W7QNw9h71TCusmCFmSVQvLr+ajAp@vger.kernel.org
X-Gm-Message-State: AB4q+uHz15Rn25nnPgLoGcNf83Y43Aw2KRpp7o4Bq8lXFu/+GB/OwezM
	Q07ZqFPrzhQbYcLMwWVDbAEfqm6iuI5J92Ji2TDPhp1ZNrT99R5R+U6J
X-Gm-Gg: AZFdTZdY59wjkPV0G3SPFpmyoD0lMciHrCxCtl//4sx38M7lWYZu+YAI/Pgwy4McIJ8
	KXtAFbS0DMmyDgTLmPbD8O14/wNjzG9+FVPybiU6jRIeiZE5hJa7zLI1kUE+NPKil+lNn0nEFaX
	qz5TUT4PZqYBh4obofB1kLnhXeLe71Ur72OHr1Mb2VtOgr6myFOoz4GWlyZI4Pt36e6IETZEivh
	F80iXRagvzO4+KlF4WHs025tbIy2jkMIZ1RH5pKjkwNTlZzoWX0LUuDd8TcN2i0/mU0miVWGAyC
	ztajLDgSOwn2z088brknNtqKy63ZtA/DUBbHTQhs4MMQ1rAz+1mRh4IkHp4YbjOFE71VWmZaLyp
	R10BaAHYavZmFqVGGyhyb+FOnT1Znu3qC2EtovEga/ClZ0ea0NQ85zShPNgyQAMDEHL3+6Uu+H1
	CwAdqeorxsOL3wowCinD/6ZvHhEooa8lqwd2mYkCU5UA8V1Q/EDYPbjM1+XCtUHbFs1dFVI8ePe
	R/WguCrdS83XU3RzGOW/GCJsIgs7vqRrRL6M4wJiPK2TyjJrN23OIbU8/OmdrAoOoqY2NUc9eOD
	0vycY5QIljvZE2pVC3aWb4tUN4gWO0EB9EaGeDTc7GrkiMr35CYDo9UMEQ+ggRi7pjx6IDgJL99
	/+KAC4kqftOM+hf0ZBytq/GZekTgR0d925/P9LGrvYgqSJqouWbbmNbyocws7bivKaY+DcApzSt
	EibENq8AXPXY11NTpAo/x/gVFTxgIebuKLsTaJEaS55iYbj6TT3pFE
X-Received: by 2002:a05:6512:3b11:b0:5c5:84d1:4b3f with SMTP id 2adb3069b0e04-5c584d14d75mr93736e87.37.1797673829011;
        Sat, 19 Dec 2026 01:50:29 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm3766551fa.34.2026.12.19.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:50:28 -0800 (PST)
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
Subject: Re: [PATCH RFC 06/12] usb: typec: qcom: Add gen1 Type-C port support
Date: Sat, 19 Dec 2026 11:50:17 +0200
Message-ID: <20261219095017.2252365-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz> <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40PM +0200, David Heidelberg via B4 Relay wrote:
> +	/* Disable first so the state machine restarts toggling. */
> +	ret = gen1_typec_set_power_role(port, TYPEC_DISABLE_CMD);
> +	if (ret)
> +		goto out;
> +
> +	ret = gen1_typec_set_power_role(port, role);

On the Mi 9 SE (PM660) this restart raises no interrupt when a partner
stays attached across it, and TCPM can then wait in TOGGLING for good.

I hit it when reloading qcom_pmic_tcpm with a USB cable plugged in, on
both reloads. qcom_smbx takes the port as its supplier, so it probes
again right after the port registers, and its init rewrites the power
role bits (the overlap from my earlier mail). CC comes back 100 ms into
PORT_RESET_WAIT_OFF, where TCPM ignores it, and nothing follows the
start of toggling:

  CC1: 0 -> 0, CC2: 0 -> 3 [state PORT_RESET_WAIT_OFF, polarity 0, connected]
  state change PORT_RESET_WAIT_OFF -> SNK_UNATTACHED [delayed 920 ms]
  Start toggling
  state change SNK_UNATTACHED -> TOGGLING [rev1 NONE_AMS]

There is no partner until the cable is replugged. It can happen at boot
too: in one boot with the cable plugged in there was still no partner
45 s in. In the boot I described before, CC came back the same way but
TCPM recovered, so it depends on timing.

Reading TYPEC_STATUS_4 after the role write and calling tcpm_cc_change()
when CC_ATTACHED is set fixes it here: TCPM reads CC right after "Start
toggling", attaches and reaches SNK_READY with a partner registered.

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
 
