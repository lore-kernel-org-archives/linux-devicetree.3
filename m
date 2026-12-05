Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490412;
	b=3kPYfxjcO6zuHfaeCT8Bkk0gnNsPtXrza0BMvDi9pfhirGe9TBSVIg+t80ha/vwudLoi
	 YiIb/xIaNLjMMTPZqjetIHr5/8UYg7yoL7ZXAp1aJpy6Ad6xXozx+1pbiVRyLmwRP7OPA
	 XoPZoV3m7WNwo9lpzYIEwNZdbMpPr2pVR39mId2dF7YbwBbR8/opl6KXFRE+5W8AQW7QX
	 IyMGyVRngfJ2P8u17MZOtTCSCOCAqv0pVUsAiaCaACqzGIBTLQH7AAn8M7FT+nRVVAeMb
	 2TRvYKeSq24lYYvwBB1dKwAUe+4Pk2WASol223FmoPNBPgrukjVkEyNZ6Lrjn0eCb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JsT835/sQSQjxStupcKJgiQPNaGcBw/xTVu1hVPMlPg=;
	b=nOHr0E8Snb/afgomxsg0zUdPlaRtabiJIVEktVx1eWihEKfkawRP1qFbCKUblAHUNZl8
	 HEr3SDcUys00r2Ote4ZVlZ4wG85uLodkwZcTyi+3eBdNpnhmjwz9JS2don9MdewXF9D5K
	 1gZW/8NIKCmM13oWJtAZ+smm59bYHko2x2I65m6p4QAcfiMRh2G5MqfD+lJwVydrNVtpV
	 HtbYrdbwvqGP9u01fA9qn0GjHyVVuHOOVh35MBEpwP3e3+6G2iZdpNrVsvr8QVaUa1L80
	 o6DXlqRPAJWajIT450t4u6b5wjFASMIEfDMUZugpGJVgO57xxplXtTvdJZVba0Cuciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNaEqhPX;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D362F606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D362F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNaEqhPX
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so1187048e87.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490410; x=1797095210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JsT835/sQSQjxStupcKJgiQPNaGcBw/xTVu1hVPMlPg=;
        b=iNaEqhPX1B8L9QfUD850U2kCrM/iblai9q7RyHw4IxzUKopvyIiqc540ClSR8UVhxj
         AI2inFv2SGrK8aEqXQQru119JS6WD0Rb3WhNYj0/VonjEymWJaNIz71dRt1kUTqCxBXg
         OONE+1THBcghK37xkWmHx8H/iaYoR3SQtTzh7hW4VXsZ6tl68JzvZpFqkEIT2mUaEkuJ
         fudGluzXQfErC4aw6rf1bJIKLNxv5LspAteq44AQI3X1qtZ3toVh++RezaU7lL4+RrfI
         a9Nno221uI4+3v2utw7NBmoPviu/OBA2iMsqJvU+C0BLMGGIEnoEYKK+4yq1PjHlTVLH
         rKbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490410; x=1797095210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JsT835/sQSQjxStupcKJgiQPNaGcBw/xTVu1hVPMlPg=;
        b=n1waBdOteHmdJsykIKygV1fJ5KqIrNTBwa93VVv2e0PRLgg8bTPQYteN+9Kj6fl0En
         KueO/jnkgY7zv304nuQ5vEalsT+4SPlIda7Am6bSyc/Jppu8jKw8eNdUftX0+CYtP3Y/
         39kUiYFivhsgEanjkAZjVqMxML6Xj3l3+4QEZ60DBRKU0HeR5USSl6A3FpXXG1p+D8zj
         X4xpFK28ChT0PdLWQvfypF3H5wIyOePUzVpSmP/GnGe+dqsLUu+GexP3ykYxDV1bJKbB
         l+uAzynb3Emjd05SSM6hS6fExAVydO/PF2HQlxtHKFG1UVOnGA8s5Yy/0BlHoYJQg+RX
         RZqg==
X-Forwarded-Encrypted: i=1; AL+hErEmH1LQjt7Ff1B7dwM4gOhHryMZqkKRemVqkFD8BhG8Nk70UURjwOPnX5U2Kcz6VNpqGL8t9GN8FiD4@vger.kernel.org
X-Gm-Message-State: AB4q+uFodQt4/xA1xpcYrQeNG8DUqBIM0v5p/qXUyIL0YSQcmPMRinHB
	mScJJsYIyT6WBbE1xuZFfn7ykS9DpaPNdHXlPkfHRtrdkdXP6wWMeSvf
X-Gm-Gg: AZFdTZcSWwj/x1gr5lqE9WWdiubuH14EfdtXhXpJVeEYCM0AYRL3vKjq3x8HGW/8HjE
	xOUAw59uLAqXVJbXX12I8vtFCmXoTkNWpu/xCXJLTcJRBxtN2/zMPmelCHj/sqS1MjwLu0LC8wW
	BFchpdxsqJesxt954wm0loA/hk8b4hnZ3hS9oxVC8iR2MloIQIIQCY4vycSAhpNwxq3j7bBA5zp
	edBgDim8ml6tIRq+Qk6Q347GWj4Mwn1EFlFNx1YpL6W6TstgLbGG1e8Djoy3PZGws9beaKqU8Es
	+LRJc24cv1R+RoNoLSrb9WcE0iPQF6UHc942kkNYjIf0EtStUFBfN03PA5vhIjRMB0PL41BsKV0
	AcJk7jwDXD6+POSclPDhvHC8gxgUWmfz6nvuylW0gcao/SUcF7JM92oJkK99G4/J5xiLt2IQxeT
	PPsM8wwFKTctNWWECnq9LRSmeqoL951Y1thdhgNvxvbUCRA1rEnY442vALTN8d/kOiWeJsvuIaU
	sVwEVfmCOz0aN3Zph9uo1BMgFx7kNP/OzBvb33IDKqMXmm+3eRwzyl0tmOyzUwGb7enrDOvbK+C
	kyGHlcOUUjYKRYLxQb45qhGYGR3OcVgTFRblqH5HNTE53Bm3VzaG85rWjPdER+iFXuqTMgHEtLK
	UjNMEfabGbjFAsjyf3XYxbIPMIkWiYZrFgwmQnLvEekNlJqOcjdb6hJl1peOH3NKKx8NRGSwkor
	LWYESIK8XvSXTVQoDSnaL0hl4w3Pv7DyI=
X-Received: by 2002:a05:6512:118d:b0:5c1:5970:ae1f with SMTP id 2adb3069b0e04-5c38623f73emr1393066e87.63.1796490409753;
        Sat, 05 Dec 2026 09:06:49 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a768e4sm1652385e87.43.2026.12.05.09.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:06:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Richard Acayan <mailingradian@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm670: Mark the ADSP FastRPC node as non-secure
Date: Sat,  5 Dec 2026 19:06:34 +0200
Message-ID: <20261205170634.1355983-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axQ9n4L2KX6UYaKh@rdacayan>
References: <20261205123947.1063981-1-gabin278@gmail.com> <axQ9n4L2KX6UYaKh@rdacayan>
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

On Sat, Dec 05, 2026 at 11:36:47AM -0500, Richard Acayan wrote:
> ADSP is only intended for accessing the hardware, so it doesn't need to
> support unsigned PDs. With that in mind...
>
> > Mark the domain as non-secure, as SDM845 and most other Qualcomm SoCs do
> > for the ADSP, so that /dev/fastrpc-adsp is created.
>
> Is this the best solution?

Makes sense, thanks for the explanation. I'll drop this patch and look
into fixing the hexagonrpcd service scripts in Alpine instead.
