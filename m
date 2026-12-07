Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605975;
	b=mgwUX/muIBXEh5EVdL05R3ZrxYXl7AuGBUuXe4b5fsEBanUkb4j3Tw1SnaMt98B3JGmQ
	 vQ6oPfAOt45nGkUwTia+L23ufbEpfniQlKkAH0A1H/f2mZcVbOhsqhxbdNtVFvAGzFd8N
	 BPecDFvJ4ArkSwlrBGfpw2RJJD93AotRsM1WMifDq7Y9nIRI4b9r24cxKeXoY/rWeyl5t
	 /dd1V3UDw4BTw1Hst5xPvhqEWIrqWhB7JSlVJZFOGHZzZ3u+8rDE03Z6S34ZAF0bNfYo8
	 wVDfxmyJ04c6PAr7FQdAOMEQYgdM/vU10yDNGU9XzIFYg8v5gCLBa30PtPZ93fjX0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
	b=x6150O+v+bcfUjAilnJbxEhpTmSQDKeSQYHEqUCSte/B1eBXvQJQpogcof8PjtHALsfS
	 7EIfpmwpHA6l4j9k6zCJksYT7D6j9/VPffaAwWnGaSGBnMN/ibfU2uRfqA4eR6YsNsq7E
	 jQ80ON/IPSRZHngAgYQK93kQKhFFboLGzRenaN/I1jWYO8A9/tQqaMEOY19E6jefsb44i
	 srsTpHJfBABYxnP/Z/XFiRbiAI3w2U8Rg+dBH6z4PJLY87mLg+jLuTU3kUsFmb2LtXejw
	 eu9Fh60qwosXjJy1IrRFYYYeWxr5wBduDZqutvNVWcVdM0mEfxQJvW+tXdcI6BM843Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgfYZ874;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63146606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 01:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63146606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgfYZ874
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1763690a91.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 17:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605975; x=1797210775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=CgfYZ874cwc5NzIU8UUZDgok1tZruqHalWEcR4N2KPysHmkRAAvpQ8ntKF/5su5q4w
         wRDZH/pNFbOYv1YRYqJ2P3N+ulxA+SYFqCqPnT8fP41q7QS76GW3j5qZmDHC3na4kvtl
         5sCM6Ls83CWoqEapJ+IclNKA15e+06+BQKyEfY3OPE4FcBTeEpGrLMZfdMLwizofOfds
         mt/xhUt9LXogB5jpux7smp54Y0jjB7JGFlJ82Y4B7RRJtzUJ5aQnIpA3+slvdJ5+KXhw
         4Nj14m5QILw9l984F5rZ+KW2IrNHwSeqSL8T74NX7nAk2M/DMH2A2knQIdudmLspxoCo
         Ut4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605975; x=1797210775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=kvlQqmyIQUJN17DrIDbgICLz7yon3mqmp9B9VWzEV2ggrSeFvYtu8GgJ4gcVj9C7qN
         kmz2aBHzg/wNZuAyEvb7Bp3TflDlfUh69CUe2nQZJm5qKamS6xIiLYbI7u1CAez52xo3
         XfdNryzLjy+RbKEz4svGkff2vwpa+L88Mx6dUP2d2uPUwqhwTr5hPBCOEJ/rEHoENVIA
         lnbLAMRnq+Im+1G+svFvwQJTa635MDH7CHI9rsCdQNvV9a9bOaXgPNc7DhcqsUsXy8gC
         Co9DriLTzFhskFU/x6sd9kfHg/vQOwx9z9rHGythmprYnJuO/BGsoa8x4nqRZI9hB1um
         zM8A==
X-Forwarded-Encrypted: i=1; AL+hErFtmCN/scTxwex2TtW6ev5Md5glyPG6BIAZ4BJfuQbxzyKfQK6WeS9gRdshC/JeIOrBarfh8wjrAVYf@vger.kernel.org
X-Gm-Message-State: AB4q+uH9tnxCeRtI10QWEIxx+Ob3breuY01vUMxMkdfU4xPuMjnEq+3v
	+cj9MSwXwriLw3+4Id4LRfwJG9TRG6vaPn18WpEKA8dQukqPRdPIYYkb
X-Gm-Gg: AZFdTZd2Ut+w3jhyy9wsnMEZW7TnxuvBtQ2O+zLap2oH3BuV3WPV5EUen8U9pzfKWqa
	MgLCd0fR47ybP0XETPnutx4R4mvwhUNC9QK5CMXxlgjGzWrPnLpwPykllFGglnF2dOlEbKoTNNY
	tFz2DI2B+TFNrsV1qRmWj8oiv0J9OJyYC4/hTz2zE4ZW7UzvfQ0jkk6LCi8zJaKFkNMQYCOqfI0
	qwCaBcydyuRzoXiyPdSzJgoQ4P1bnX+JNxeyuor/bzhZTrP8XNtUyS8x7bJcpaSjupuhHnWTTMR
	aiZOXT+EBHDoCRcTqLjr1zFsXgOkkNgNjVtIX9nztiTBGk4VpFt47JHNoIAVR3OYFMKzeFoC4NL
	TnFWZ/SbGYXEnSIWzkK6Q0jdLzwK1x2Teb+uw4ygZrFJrsy2oOoRwB/n/uuGrgzDgZ90y1FCAMp
	PO+yZMZrUH0OLFpM5ljkGP4AmDAlzrJnj4LL+RGEd7OjS/Yf4N/WS68eS9p/XrBN71Djt2Xrnny
	9dkJ7Yllj4qWcjScSy6cxsso8g08Zb77fqDLS+TSeouvKOYyOulAq0GXlW9CBK+5bI1k3va+ezz
	g7wEzscDovg2BPLkzhG6pCgmT08=
X-Received: by 2002:a17:90b:5845:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b5e06492a8mr8515373a91.19.1796605974816;
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm19095264a91.14.2026.12.06.17.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen Wang <chen.wang@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Hiago De Franco <hfranco@baylibre.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen-Yu Yeh <chenyou910331@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	sophgo@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: sophgo: add cv1800b ethernet support overlay
Date: Mon,  7 Dec 2026 09:12:39 +0800
Message-ID: <179660593391.190466.10874045366777541106.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
References: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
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

On Wed, 04 Nov 2026 11:52:32 -0300, Hiago De Franco wrote:
> The first version of this patch added a board specific ethernet overlay
> for the Milk-V Duo. During the review it was pointed out that the Milk-V
> Duo 256M already has an identical overlay, because both boards just need
> gmac0 and the mdio multiplexer from cv180x.dtsi to be enabled. Instead of
> adding one overlay per board, this series makes that overlay shared.
> 
> 1/2 renames sg2002-milkv-duo256m-eth.dtso to cv18xx-eth.dtso. Only the
> file name and its comment change, and the composed DTB for the Milk-V Duo
> 256M keeps the sg2002-milkv-duo256m-eth.dtb name.
> 
> [...]

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
      https://github.com/sophgo/linux/commit/fd3586faa44badd7feb50e52d9dcff06cd8ce2d6
[2/2] riscv: dts: sophgo: add Milk-V Duo ethernet DTB
      https://github.com/sophgo/linux/commit/a7bae38bd696f084365425ae57cd120355fb5ec0

Thanks,
Inochi

