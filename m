Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425186;
	b=FIOCF3BpKv7id42Fiki1TGDsfCHE0DZ6FWGUB1vaebv1iTau/yjpYWff7Ao3EJGr5Ppv
	 x/a/LqHJw9U91MaCZQTdslIWujDeqaNov4mfnFYsw5PppcTcCDsu81D9tnrvafH5RyPeg
	 1m9rk3XhQif2ZF3nY5Ksb5mRYVsuNXx8pPAWZXA7Vmo3Ca18/Q53uNbogLTDGsMuIPfh6
	 O4uSysSGVMbZ7gtVgdkddT6vG+zzmltEimi1Fa1i3S/0gqe1FcSDa7Dzt5ijiSym3Nnv7
	 39ovYBnFfU6E2Ok/Z5lm9XkDP0L78OhQycsLrew9+/smnyk6LbAc3aQBirG99hYcQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
	b=vRE7svJo14woWmlPrejbYO1IYEmcsIJ39vefmQAxRq27cjZ6x9F6QfYlH9HN6fTPq077
	 UN8nzf1AXp2VyaBeT3gLc53Xi42gqMig7KF5rD1/NIGf1d7N6uRwbjRfsUOyoORb7LWoB
	 dgbUESQ81KaHPtZ5mGIBuru6rNiJtgDyEMNrGDwm76i6bZDCLT+bv9p1dS1p2fH9SxClg
	 UDa3z3TjPsmh2nxCzCz3RajvqfTrTNhopK9zO63jdADiY/eeqmFS60kjHNEt/C+/FCmns
	 Q/XTaJmeEs128QoebZSPPaRxCgsTncyccu2j8N5MOfRO6JFgDgHgDi1dMM/DYQr9V+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02748606A683
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02748606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1a3374400so988927e87.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 14:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425184; x=1797029984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=Kw9klONeT8C3Plw9kmaHGPrto1Nd9XfC8FCeY4nSksO+1nOLt2b8peTTopeFcoSOJ1
         4luVyyvZqtml5Ex3KoskUmSkc1eZ6TQg3tAwOCDTm9snm33xavYrh+vMs9m7KAyafVQC
         GIMyrV+URMJCZN3SKtZ9t8yUmlWzA3DMWhmwI9MAHuKDZi/rWNTKja+AR9KsYwDpW/e9
         o8T42lxWefPoWGylb6bIkensnltNL7xJk+RENBSplf6fUiyQGEN5hcBUtXjvqfdoqf17
         wW7Bh2I2NCaa1vm2YHsx2YoscbsyvnfXU+zvSgaC4oxuVZ/OifsKMXRX3nysFtD4HZaH
         0q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425184; x=1797029984;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=CrKGvPa5P2rHxcXztg00tKjy5SR/6Gka8T3/60QEVF+Xc4Wxzx5EzhDFKnmpOiNwwA
         GOXhcHweNZ7hoaWFKHDw99+qdMeCMmjqUqxjl0zeSXFCUFlz1tv2JgF+0Z4odg9ZuvBb
         EMSfLbXGQwKsmuh7XgimvVJ3FKW41p0oJfqBgwh7IJUmCNJBS5AjGumzxEZL21OTB/n9
         /FYImXaImKETmLbXvy4CS7IJgWtpzfFZmCdiZw0Sm1t1yszmmL35yJfvMF6cfyKF9ljX
         7H8zGQGiSh8TYLYDb/Co5XCCqXzwBDVcgL0AF3bjLZDrYBRLEsAGnKYecyXX+RxjAZlk
         ACeA==
X-Forwarded-Encrypted: i=1; AL+hErFjBp7867N0AypfC9PMjsJX6nmEKKn8wq/oLZB0jSv0+JiKiDP/bNhZu/C+dW8Pj5E+9pSfrZxVHTZi@vger.kernel.org
X-Gm-Message-State: AB4q+uFb4nBcIg3iP0SwCweYKyiBwOrdcgIT3bKMEzBqpaVjAwq0MFEf
	AHCi0m94wGHb0gulr/JYwNZYfdFuXTphlT5+t7D+mCYOnwSsFSTxh0Ui
X-Gm-Gg: AZFdTZde9OLY7RMqyHnoMSBep7whCfzAvH1pPNEe7TVD14bZzrz94FzTUbLo8F7grGa
	CIGsPbxpiwLy/0kZTptRvQBctc0fktKlOx4zknWY7ZXd4WpSso9P50WpahA5C8ZYgn/h5IGCoC5
	7CUlj9wfdmgRveh7sjfcmsaKPLTGO9TkZ/QHURFl4VbA6bwTtc5qBkVuTH4tMMz3r8E7KR4jQVz
	WuIvDHsdhm6od2KkrHl1MemhSi/XLO18w4nPeqNmZ9jywN2dfdNmkT/q0aNcYbCfTOJcI8mpDBD
	6c7JLX7Q63WrMtQIcczcqyZ08lYZFBWvPdPP692t1isrryT0zSBwI+ukBvpP4t5MC8VunsmjNDc
	TFvHxLeEpFzho6VKp5FHxWJ5179uzSvHyTrltLxgvQDbgUphv1I2UmWE3xCzsIJpmKd1QjaQU/h
	E+rjmX26gJ+mVyioHUj/dfhMs5YoIam7v8mFPhbENr1vFZ8RbB2PDt8Sp0Wz6FGkH8Yr1TSd3LO
	uP1eZrq/4a1o5rJr7mq+VHiQFHg+l5rMRWCmBnX5js2+6pSwwQAwg06jRXiIRsahVIqR5jp78ch
	LgexuC9dn3KF2ed9EfUq8otgLSDQ4dMCwMxIaX2bJBX1vUh1sBBlKcjkj2YM5rg2vggVwyvK5BO
	wfYUYN1RJ8Fh5GSqcuOHHNangVpgEIqScpoYn25a74bghMWG9ZC1LUCtZCepz0DaRfr69iK/rYw
	3c6TZiKJR8VofKd56A/cBN5g9AbS3j8PI=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id 2adb3069b0e04-5c386186ff9mr943594e87.30.1796425184010;
        Fri, 04 Dec 2026 14:59:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:43 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm660: Add the charger state change interrupt
Date: Sat,  5 Dec 2026 00:59:26 +0200
Message-ID: <20261204225926.630082-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, Oct 03, 2026 at 04:45:23PM -0300, Fabricio Akio wrote:
> Describe the charger's chg-state-change interrupt, as the vendor device
> tree does.

Tested together with 2/4 on a Xiaomi Mi 9 SE (SDM712, PM660): the
interrupt is requested and fires on charging state changes.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
