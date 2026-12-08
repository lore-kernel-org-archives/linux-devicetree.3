Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746591;
	b=NaigDA5k1w30QvCR3sG7VEt39BfdEr3d59vu3+GolCngVxVyMTEW7zOGEvIpSQtglsrg
	 +HrGGi0vRZDDTc4Xnqy8ZfumYBKs5vhwnGTQER83/NaPrU3f4OnvPOfULlWDuOdbUMB4i
	 +Ti1dYEtYbj11FdjckeXHIuoRQU46McPdXocV4B/Pet56vwUFVcDVjBFX7emJFMiay498
	 qmWk3ro08ZzY64G40Cdh3qa0hT0DuOb81A+Bn4ChG5hDCOdDs+YYmQdUzHrt8OUY26RHV
	 kSiA550JequwyzlU0SfMg1H7WvOqmbaJETVrEHnYliBYIFqvA/gsHyXoyUqYro4q7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
	b=16GBIo03YYu+JsrByYqpc3oBh3IjU6MCMxyZHfBOHpW0WL6EA/5UouWJRTN3r7+5EyJ0
	 d0G0XdVnbxM2JF6gKp698FT4wTSIhfOTOzuDhCkqP1PyWDb3upDpJkcdrqD9Pc6HBA+gq
	 vef3gKkud4OBOoygNNr/+jN401rsAJe2fjQfu6BolyrJdWoSvh1st/gMsFXuMZ/bmXNk6
	 +kFZmYqm9K5luBQuJxqhFx6E1DnFTUkZ7afpgl4XwoG8Y8DheIC/vAWipelTC5QQEbyl1
	 5eXaUtnhnAPWDFasz3O83COdgmuIe3vTjFVbJ57jNabt2qy6FFo04BV4IvBu0vcHArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZnpizP2;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88099606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88099606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZnpizP2
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961d90b79so1381585a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796746589; x=1797351389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
        b=QZnpizP2apEn2rdv6gwW4ujLFuVqmDWEt9abRKTKePsAVSn5YPa/d1JIETUNUuWg3H
         +LTcr1QS3Qvn4MlJ1+08OmvNoYKG+wxua8KhcRyWrpdGWZMSpXZSviu5wRWK0v/fWWdG
         YiXUCUL2LpKmVe0FYpGPYkAm04Y/Z/cM0mG906hWZLOot/Oos2NLUQHbk8h9Y4/js+D8
         EAtsZiY6XfpwyBe3MamQvDuEYhnefa9MlpbvINZz+rZmVN3buNd3K2dlwTyZj0NPPvaL
         coOzkn/9gwuhx1ThiIBtG7krf4UcR2WT31WB0RFFDler3gFGlr7z9rpd7nJFbKQ/I6jQ
         XZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746589; x=1797351389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
        b=BvbNtKUnLlrXFm3R6LfhwH087zoO9QbVbxOLQm7Yv6GXHNEMEWm7sNBfuA20PqrxMF
         cRfvreimNvM3UyJgIvE3JPqlXjg9UqbRyMzJffbL6Jdi/D8jnO+L1m9ymNK4mS09ZtNA
         ksAk6XTpz5sHHQuQ9qq905kOden8wd4Zmq0JVAI9Igq6bMDHUWIT1AfNfztmqbtrZZw9
         /eW7OUCbgyh49xugHlFzzSWN+8CLAqJzI6wkiCkcszmAfqFmERnqqpOi8JG4qEq1P9k2
         SJzfeRArdUOInsGYqtBhU2zpTrphpNxoL7Jq6QFF7wsO4a97hYYBm6eHKFSNCoKGeWnO
         NFfQ==
X-Forwarded-Encrypted: i=1; AL+hErGLpBDO4FEnKW6an47eoq1MPpNDJrCYKiPa49x4WgXxBK9yYeriWBrCJpm0v25JHzvuLXUExbcQ0Q/+@vger.kernel.org
X-Gm-Message-State: APuU4Z9KoQJ48Z8BeRwZ7Hbrjv3tWewXNCXLOssd7lKkbNG0twYSjb1v
	vmGZv5ScwnM30TrFOHVU5eekRmhU/s7zF3OCNzgmGNP5ZeRXhZovcWsC33HfU8g0GHPzg4dfLZG
	JB0WA7QY=
X-Gm-Gg: AZFdTZeQigxou232Lgvcr4G4tDdvQHd8fPAR4RAu3aEBQ5JYdUQP8ih8gLZSJreKm4V
	pTu1RScyuSJluAVQ3HKhc4szkxDOO334pKXV+WjvPeM4CqgdU8l4mOL5CVd0Vm3YnoHiGO4zl2j
	SpIrK/LvZSjK2PFBGV8I2ANzWfCgEKiHrBByalvtDo3Tr5O+oaFvgG9838t6rEEswss7Gkwdx6w
	2bD3RHGMAXtht8pqBNPRfRS2ZxMjS7GEoB0q+OVMqZclOuNV2/lcfkNyXtJYcvJkSwd3cbO1o9x
	/BLx17yp582fAn+CwssV6np0TFjS1HMTDlrzzYTxGS2UazQTMtajcHCIuvtj+2Zvq57QFna2LTl
	ghzs7RdALrmWhX/8B8D7OijMm0uApCbA7AsCunMVb9l2gob59KbRa+3+ikgznAZLpt7u0kU6/aG
	DYLj56SDK98ZtcpN3RzUDsSZ2ku2hrAO9/Yixz0Gm2mF/g92QuQPCdtQSOIeIn+0trKHPOiGesx
	+jbI6c2uq+na1EVmzDEdC4acB92BRZbITbBStTp4xArAnAzEzjgMQo77gcrGKQPc2KtgDr3cZVl
	rLB+v+21Hg==
X-Received: by 2002:a05:620a:a986:10b0:94a:73ef:e002 with SMTP id af79cd13be357-94ac2e49fbfmr6248585a.13.1796746589321;
        Tue, 08 Dec 2026 08:16:29 -0800 (PST)
Received: from behemoth ([2605:a601:9b7d:cc00::b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4dba49sm1202350985a.27.2026.12.08.08.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:16:29 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Lloyd Hazlett <lloyd.hazlett@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
Date: Tue,  8 Dec 2026 11:16:25 -0500
Message-ID: <20261208161625.14341-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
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

On Tue, 08 Dec 2026 18:23:51 +0800, Wenmeng Liu wrote:
> [wenmeng: use bias-disable for CCI pins]

Re-tested on a Dell XPS 13 9345 on 7.4-rc5 with the board DT [1] and
bias-disable on cci1_i2c1 (GPIOs 235/236) in both default and sleep
states: the OV02C10 at 0x36 probes cleanly with no CCI errors and
streams. The carried Tested-by still holds.

[1] https://lore.kernel.org/all/20261011204125.8357-1-lnicoara@thinkoid.org/

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
