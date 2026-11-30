Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052125;
	b=w0QnUEYvA04vfjc9Gk29in3WYZiDe4dPmTUDt+BMlz/cwsfO83wWbNCFCsU0Y77o4s5P
	 95u2aOkTi9cHCwXyG6Pj7Kx8xPMB8YP2kHDC0V7iFySG6FEjVb44iyMOg7DLsBuKym29q
	 yPYIfYd7M1DIrliqQaGfSdyIJEKd5Uo7mTWg9ZzCwARu5ribsZ0yA0nUlCbfaLnbnCroe
	 3lpuBIPR4zSBfN2iz/Z5EQPhbc5zM621eO5kCPGU5YW+MqqMm1TlKe7mIE05sHSXWlDpb
	 pZkTY57CTynVDjxKq60S19aV5cGFgWTMtpb+7qGUB2d/Q2kXdJ/4zleYW0OK3r/lOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
	b=NuJPwm3d4n54EcukHGmFy2pFPi3gIkgYdKbkXUyUeG8uNR8Vwr4vninRpBgVgQgVO+zN
	 fMpb0ZPmfefuXhCHaOxZKPsJBAxZgdG+AVLQ+0RO6fRxeyU+Hjcm6pWSeR7qjW01MLxNh
	 2qZffszEPFSwkeL8gqApUjQKn4nVJUihcKFoY2dCPW51ZWhxtWVIQyV1G4f17z717CUSo
	 6VBFA99NdW/UIUMWf8fZ0pywsje+0kD5Y/BYWqcR+lQ6QZaGFhAgjzFDssf06kKQLVGx/
	 z4Zl61JLLste0bT3lU26ZGciqV8qs6BJcS2pTK9YLd4dCJfAoZV2zrMRnrC+yMA/8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5FF606A33E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5FF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c10dc41270so10910958e87.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052123; x=1796656923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=BdjVdZsLIe98ozG2oOa21RUnBu3YM7ko1ypV670QR1lTMY9JtULb5QPyBsE83z3J12
         wnrlnMRtVgO9GAaU3QnJuzJUZIoZp2vhoLPRil4LEAdh48UckNS+NygPCCG4T2xDRXe2
         4emCimJc2LW46fI+iDb0Zi76RspnW4tifXYAXfBgsR3pjcV4GMZy8XfwQTnuHjJfbhFb
         ANcPJSUZcWUHFY9DghRdd9dZ4D+5LQmAWL06Uw4loErDK0mTaR/G2c0MlHWeTR4ieQ5G
         Fal/xfBTFOlTYaanKzhOxQp+VE/8iXyNXRyYtEWmF8jw89jPUNghRGpqUberx1WyS7rj
         BBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052123; x=1796656923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=YFWkFgqEynM+fKo5WnWnBeNMPYcJW5XxGYbtrbOUpiS7Z+zsZjb2KJ874iZi7pcyro
         qym+TLG8eBr5xm9lT5leUZ+YEfmvfH3jVcx9UA4N9LH8ko4xYAm8UzE2Kf4142wtXLGU
         z9PF3FwFFClKZNaAiSUOKUhwYYdsVrCdz8lNkb1FLA+MJtHE+jBHQs2GpHxnNN54L18H
         wJxZBRs1O6/ryQ6ovDtI+z6m1zTg+7nkggp3f5RDoqsh7LiaLzIrMEIpJ9C3BMIaaOTm
         V76w05OvAkybcH99CRawaanI2JdIUrMuZZ3AZMDCpZ1m55PJaNAY/5fWOBwcWn6hPmYB
         X0rw==
X-Forwarded-Encrypted: i=1; AL+hErGSrsV5wfXf0MUu/8mpZJlrFAnxsicEwj4WVd9KHYrW5DciEqzKCtKBaxy4jj1Gj9xxSV3UPpg3XBnm@vger.kernel.org
X-Gm-Message-State: APuU4Z92F1ahDokAUN8mOuI5OD9LlyM3BPAiSwMYnYPwEI+8mmZ59Px7
	3VxhGSnzeEsx8VvdKCvW0IYd2hrBqw8m79mBoKZg8cKhka8j4nRdBUeM
X-Gm-Gg: AZFdTZdjm7di1ixt9S2Kq2B1Iwfdqss+jtPj5LD9OQNHm0TLAJnv1+DbLCGvJcMdSqm
	bMt3QiVtdmSPGevHJIHSm6IzklOMTw2psYrV4bPYz+6SjEXLqMBZW9eviBEieP1LBhHf37P/Zlr
	lt4ObrNqQwkTyZyVHR1KOrhYQaR/REO1YfB89gOHYajr32LBLt7bvdKOYVf0bVJcYKay1lsuz/3
	U9ZOfVPBYXTC3IMMvOionNseduV866ggd6PXPHK2YZ0CQzYMddD+5fUfgQM1CRn+MOMuspcduya
	IWLAPOye1+nZuPYgACvGK/G2UuP5FBDEZTew9jhiVRyVu7QngP62ZrJHFuhArvk1cVW8piwRcMW
	0GnqUowg7gwC0VgryiZNRFQK/U91iwKIEpZiKrt2zLKl2mhkrp0DujJN93ABIPzntL61RiQ4KyY
	tf4jvs7ycFyWpasDgmyVc2KXppuunjOymkC6Sxy5pA22vNv5zbLBcgOU5S7OsSy1sNf/ojzXWXj
	zU9rfxcXKClUrLMl35oRnHUOEWmV8mc6tivNaye68B3T9wG5/DQt5KP2mNZ0PJclrFNndXKNgti
	CNqdyovjHmU8QM27EGAeFxswbGcUT8VGIHlMNbLAo+MEix8btuLIIeGFE9YhGdTrBR25qXlzn18
	ZzXrlCZyymD42lRNnzZkUecfsdb8zOpQ4W4to9WR3M9V5Yiaz46auqA9jetxBnY/moIPdYx6JQv
	Q2ZA1D1Z/EY+Vb01i5Fx/+pWluKk226i5z76lSEMByPiaiC3nLR4A3
X-Received: by 2002:a05:6512:304e:b0:5c1:4d5e:90e2 with SMTP id 2adb3069b0e04-5c1bc7c9f7fmr8785630e87.27.1796052122645;
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 17:21:56 +0200
Message-ID: <20261130152157.1120287-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:50 +0100, David Heidelberg wrote:
> +	return pmi8998_haptics_write_masked(haptics, HAP_ILIM_CFG_REG,
> +					    HAP_ILIM_SEL_MASK, HAP_ILIM_SEL_1000_MA);

On PM660 only bit 0 of this register sticks: writing 2 reads back 0,
writing 3 reads back 1. So on PM660 this sets 400 mA. The downstream
qpnp-haptic driver also allows only 400 or 800 mA here (ILIM mask
BIT(0)). The stock DT of my phone uses 800 mA, which feels a bit
stronger.

Other than that it works on a Lenovo S5 Pro (PM660, ERM motor) with the
8/9 node: rumble, constant, sine and custom effects, gain, and unloading
the module while it plays.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
