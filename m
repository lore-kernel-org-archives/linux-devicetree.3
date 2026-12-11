Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023395;
	b=dKE23ULtuwD4/K84yhD7xpbsGbAI3p0zLww6P0QlnHjluB2tXcWZN5aXVKMunjsmXE+C
	 2yvHAInjN1WVNSfeh1LoQo73ta6vsdI+FdUguADnM1io+2ATkROyTxUjH1vvNP67HGfk6
	 ewU/8TD9vg+eGK8zGCDkAAgjyghiPuRrXJ1I2Rv8+1OS4dl2Kc9LQ2OXeMgnpMl/Hrzbi
	 orxdcL74EsBjorPopg6qkZWDA7MhtwYiBUwqREdb2TlngXZJIDNL0jx60sQ6gFZn9GZGc
	 60SEUIooCjFUmxlnd+YhQ2qDNRZPDDphSrK6SyHg3tYsHnkC55+oa6YbYKYDwNkLwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
	b=rx+BSAEaiL8b4lZ3ZwelXe2obUYCA+uAgUZLenLTEvTxBept/esy8sQcYAqK6HdhATIR
	 CmuoN9UGRMio48d4t4JsjH+9ucgQhF+//4/NfBqQZrlt02GnA/NUpMwwvBkTZYSY65Fo4
	 hghUH6o+NhLbaFJbDasQPst6Ke+jHJTHSZJKYX46uYVLPNFWkLrpZdfWZ9Tf5XFmw5ngo
	 LRsa0orb8EEndnx+dRNvZ5e3gXj21N9Hmhkiig3CMxA/+9kk6piadqHhxBZ4Fmx0mEU79
	 psFklxPTMsZMhVs4/Wvx2tBikooib7cIeH0dRLZGQ/lPdTMdie9F3iYWXPTAEtMI3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpaXDpP;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF55606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 21:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpaXDpP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so8259845e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023393; x=1797628193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=FEpaXDpPGrp6ENZnS2yRGzAt9VmoFXL9zqZmFv++CCA2uepALlpUwqD1DcJ5uEk0WZ
         CefMC3ZoM6tzIndj9MFCOnnBdgMEggK1C/ului5cYJZDqDnQ9W/0mPN3vh++3OSPi+eh
         f+uWrkNdo1sY8wUrkW2KfgLUUMrRMlN6IqP7lEFfLBKtGY68Tsz+7Lg04SB/zNBX2diZ
         IBNhSZM0XnJlDqZFeBlhSPiY47W1RWkdWnQOO8guC6KH96spjZSJdNO8A9Vvu1yce8N1
         g/0VxyNe7tvUqehB2G4w90SGqdvcDmuchn748iFOS6mMU2TLIhvv5rQN0xZBRbHIQhV0
         SnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023393; x=1797628193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=dA/NcmZ0KZAKrJaucB/80hEYNn10ru2s39lu9EzTucPSf6swoKd4WzYHfSUmBALrIv
         7YtDt3VW51KVni2nPY+7Tksiin50LnKBDw+q9RRuL9w7f8RtnYyloEo2r+jQkv5NPNx+
         HGwExEL6bhYe4mnjt3Dqse37QjFUenyminzdTPp/B7yPFo8YY7alueH3zIsa4wDKKpjX
         BtIg6FXkIBeDBGBr6wgvHfYt5IaAtyjksQ6crOKn5dLnWZwSC/fZwd4+GTMjQkZ7KrUg
         F6PolXMSFDpXFoXvbpZlsdNVGhPohGn+XudRKruVpQVQA6AEiMCC7uGxNquUnIk+Qgd5
         lr4g==
X-Forwarded-Encrypted: i=1; AL+hErF8Kv8OXno8GxzOL4fe05mHhlU4TDE+tDAt2o4/QzExfdCCBmbmobKK61slC84alQ8PfcFHokQl+Nyn@vger.kernel.org
X-Gm-Message-State: APuU4Z8n/QHazRat7V7gbwXNd+x1yg7DeKOJhwnC2QANfzxttUhNe0vH
	Um/gAo5ErFyherfNripilVBCL8wplnXlb0baMJ9WK6e0JtYVGAiFme33
X-Gm-Gg: AZFdTZfx+KL0XLoOsRZFM87GrHrEhsEg8ZhFXtSOOl+/H5Z4DIPqRhRsGSngQ1V5U2R
	n65qfz/LR/nHIzOEvdCGUS7mkVkM9khRrtkQcZ0QAFjqDShYKunYOefC26pa9K580jLZwAfa6YI
	tnoE5uDl28ro9T015aQpL9O8IZL32tFhCzOFL81FVBD9pmJmT0yJqWPlg9k9anmFRaociaK+5/l
	aYSK4kx0o3dWelH5gNLloX9DRtdfLMT5JmcewgJR4Oa9cMLsmWE1O7CSVsdCqUe0sV/PF0Y7fIU
	3vNgmFtW2d/qbBOE/VdJNA/ibbqwU3OwicoV5343F2zW3nnzVlDu6k+sJECZfpIgyCG2A9JAp9E
	KutG0esj6sCXvGtjoNMigGjK1bBU+YZaVkA+JIqMpR3coKrD/8Prhjbq8RJNCl2GeTbDbGQgVBS
	gWcnR1yNlcY3Eb7b0cY9ZeZxComZwWiuoKnci8Ts+3PGOkLIRExXDMtc1dZs8Iy2HF7YxSiYtvD
	X65wKVDotUwmAl6JN2jcsN+2oIU+RegpMeCqejuCHpbeGJGpB0O6zCxJQL6tgo20xZNEH8Iw0Aw
	ttmIJJPNY75OHqgvOMGXLlIi5funK2lavYGaUE0SoPfmkxgX4Mc=
X-Received: by 2002:a05:600d:82e9:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc2f602b73mr49191265e9.34.1797023393079;
        Fri, 11 Dec 2026 13:09:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm58700565e9.13.2026.12.11.13.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:09:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 22:09:50 +0100
Message-ID: <20261211210950.2537003-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com> <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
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

Hi Daniel,

On Fri, 11 Dec 2026 at 23:09, Daniel Palmer <daniel@thingy.jp> wrote:
> I'm not sure what parts of the SSD202D you are using but it's (I
> think) fully reverse engineered now including the DDR init so you
> don't need any blobs.
> Maybe we can work out the bits you need and split them out of the >700
> commit monster branch I have and send them first?

I would really like that. If you send the parts you have, I will
happily test them on the Purple Pi R1.

I really like the idea of running the mainline kernel on this board.

The board uses the UARTs, the SPI NAND, both Ethernet ports, USB host,
the SD card and the WiFi on the module (on USB). I have already posted
CLKGEN, pinctrl and the SPI flash controller, so please tell me if they
overlap with your parts.
