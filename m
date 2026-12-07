Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605970;
	b=2pPOmRG37pSs15IVdvLWPz9w88C39cB4rF+zgCvG3BetiHI+236IINzwp520Klbaz6Nt
	 /nbIHUJQe6lTka7enpcpsVTKgMQt2kFSE/k++dM3kyo9a8npog4DBfX7eQiM4h9OP1AwQ
	 rb8rEts3hsRaEjp12l2xDTpZgIQRbpImsLdmgVYnWEOVm9AAUWrHI7NAs1GmjZGpgxtgK
	 1fJefvOruCbKbKtpNiRqURU3CC5hUWGNbT57MJQPE2Q2IO7YqyHFSK+8xRAvEeLOpPhtv
	 i10kTtJ/ZGuTpTNvtv89Lb0fPBEupP7YbQXGGGedMIdN+aNoG7Pa1yZZzpri8OYBsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
	b=tfKul5gpMgNjZlJ9+30nhBwhjK5vHZaJ30nTJykO+olTfJibj81bNyBP9dFoE06iiT2W
	 OUIsJ6ykPrpH+ja3kj7iMbLdEIKVTlPejmWDEZ9HqGWmvitdMLrBl1++Ar/SC4vMrIKqR
	 RcZT7dVEKNhjkc2Qn8S9UT3yCN9D0J8BAPwYafchZaI2hNeFqxEQdsz47Kh0movAOFbIJ
	 r+WtG9JZ1Ea+CZncN3pDSGAPJx4SwPuvrQV8bEKaLCcVP3mirUiimlcyICfYJ7UBp5E42
	 Y8R8XNbbPwMr4O7jD3OcOEGoYCNbdOkskE197XXG4noXQwVBMKUbZcm1EspLL5A+bYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWxTHJiq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CB4606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 01:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWxTHJiq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso18134035ad.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605970; x=1797210770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=GWxTHJiqO6N0oXxWZgIpov3WF3Q1YnyaOQYYDDWA5Ir94DijD20bayLcpe+roh2Kz5
         KqW2ki1A2sR5TXQDqyyY/7gdbhAZa4atAhi5LyAOo9Ihjl9mt7X39WYGm6CgGBxegx5I
         94hFKQBhiFbLMvhcIJemHEG3jEAYBoRD05XHG7BOUauBAXDHfLoelZARY7+dvyzDn2wz
         MVCR3gKmId30luDADQmyTK3zpryI58/9gi0u7smod21W9oxDcqu6licunZwGsC9YtlxU
         l76po2zqBMjLZJr3XpdGvQNxO5Zdsr4ChAlz6AOJox+ZYly42A82XacCXNhl1pFo5/Qx
         XctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605970; x=1797210770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=UaOrSpYnyn80YsrF0w02+GhO8ryOJHQdH7YhLsWHrZ44jUO3TavrO5SlsaCqz9kD1O
         HFZ6QxQVuVpo5XzgrbmIXAqAgg4WFb2Ptgx3HGpU9YKFifwCyvk0pr+FciV5iRyeh124
         v1YUjQbKyf//V4aCFaXs0SbNbS3EYPZkiW0vva6ZSUjh/0HlRw+zFJdK15Hc+KMHypnf
         xg25Wvnuu3/MUckiRMFuDLY/b9kUcXKtTzYWcF3n9JsBtIdQP+kEwYhRbxAWwDoD6cQ4
         quUvOF0xfq3gViN9FdiNwMxmyEsPNydM0C2mWgqaS7u9UPGPnvPoCHFB3hrlc9QfDlNX
         DcEw==
X-Forwarded-Encrypted: i=1; AL+hErE/Hy5xjZcXMjbVQSAo/qjm3lfreJzzWigqElJ3+Ms/u83GzY0A+uLKzhWJlShGqZWoGyGromSNz83Q@vger.kernel.org
X-Gm-Message-State: AB4q+uHnd9jT78k+6YryoivkqjoEYf1FFE/OLGNEsU6PSA/wDgyF6XLS
	BCeg1uYCTA6xnwspaC7UgU6xryg3KAipNpITI706xymRuD3CBvOkat3x
X-Gm-Gg: AZFdTZcHcsL4DR76anYAqc6L0G46LGLZQi2EPzJdq1n52ix6T1nvUq5XdPeVNpYKrli
	MOYvdQcIJNH5A4MVBW3vzT4GRAJbGquc98ti+/i03mAg2LLhKR37+UBKmLbs8J9ZZLww8P0Xm26
	DZ8aTC6rSICjrhZ/74GXt4PAE+sx7y7iB7p2fVeMp9aHU74zLaRs1kzbhLWrvcvs3ZSoMW1IOQV
	OeMRRiMvmBqR2xJSKxQ/yiZ7r0G46kq7rM3n1xSXLeHeLTrdOVc8ye7BI505WMESbD9syRv5MYp
	96SSGDHzVAmN7BRg8/APhs1cnpGHTwS0++nzmBhqla9JsQ5G9p3loViR/Iqq9YyXV8kkG0zacjM
	Om4x94+aONy5O3JATS7UfxBDHttsNGKIY+UVuL+vXdVHEi9/RvBdfObJ2lfIIMJs33L6jElHtOw
	2p70E/Lg1oOs48a3R3DaZOQ8vc6Vdt4ZOQMbum7RkRb7tyD27LD1pVJdjT6LaivREg11sBkrEll
	pmdYqGmqi0JUd2MQrR2kcUO+4+/0umbvkGfsiwiZXuh039eFCO0/t7ksxXMrfF6mMRrQGllBArc
	s1klhXQPBsUI7Fs3NI9WrzcvNm47Z6EqelnyPBDoWdhKw/sl
X-Received: by 2002:a17:902:ccc2:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f1ba05b81dmr58746435ad.3.1796605969821;
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm40918225ad.43.2026.12.06.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1/v2
Date: Mon,  7 Dec 2026 09:12:37 +0800
Message-ID: <179660593393.190466.4785475451437212946.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
References: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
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
Content-Transfer-Encoding: 8bit

On Sun, 22 Nov 2026 21:33:50 +0800, Han Gao wrote:
> Both SG2042 EVB boards have a PT7C4307 RTC on I2C0, same as the
> Milk-V Pioneer. Enable it on both.
> 
> Datasheet: https://datasheet.octopart.com/PT7C4307WE-Diodes-Inc.-datasheet-180988416.pdf

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
      https://github.com/sophgo/linux/commit/c6f30c2efce67b24cd9fa6a45d171e1877e301a3
[2/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
      https://github.com/sophgo/linux/commit/78d7a045c43035c1360cc5a8280a2c77462abf33

Thanks,
Inochi

