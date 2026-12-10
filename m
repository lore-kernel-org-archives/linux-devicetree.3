Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920846;
	b=jJq0gHlJqpIJPSpCgrTXI9FRHjYRKVn6THrfBnYAGi235baZelml9AmqGX8zYc2w+rpC
	 WGmrw08ggaUcDmPJSrq6sBf8Zt1CagHgSISlfoKiu+afV+A2bFJMwB00K+uK2ToUeeEU5
	 5FV/o34/tVqG3DXQoNtXT7U8VCW3il7etEm8CM9ELE6mXvrlOFWNHRHiw9RxmrZ59v8oC
	 8lgyymlZJywTdaDrcQTseCls9fYvWWE8DuHuTO4qHiwhHwwE3Z4XWU9rb3r2gedQPRBHX
	 THeAcBWbfKRox31a2A1dB5UBJeaIw7RpV5AW0m/uN+CaNXlQ2n71iNl57gXuxl8s6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
	b=l+FmusT5tZQmFBKvk2cPqHcBSncmWaU6yJVLb5d1vskyLKs8Ze9Vg3l7v7XQJcVq30mE
	 CR0EnQRQuGxOTDOfCFz17ZkMJgak20qdU2VsS/ajdvp2W8u26d6JIiijctBITobYwSceh
	 9xNVRGIncQjQaNcDqae9ALNOnbswbnMnvQU/zazP4I1yxFkmfbUg0/PwrH8GeKR/e/WFg
	 mwL6YRaRciXWzcHEdKt2QFK0FtIeAPi9QNYZNxsO52Mybh95dsICtUZVvZgWFArO36Ur7
	 +GTLq1++i68sDN6syaL2sqoZ99YgHgkbkGuKDGeQ5IrBGggiEg/t/DfG9eStKX42I3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6E0606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so17886825e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796920845; x=1797525645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=RTEvZZ1XH45tCTY9wnvI94nsoXO1rEHwX8SXET8JPCvvMZY5pFGD1na/QfY3hrzapK
         tkeDDuhA2JgD90MBIJAaGcWHXn+FnbjOt0ESWcywVZ6k4d4NEaC8f6p8/DJw6KMKURBf
         TMxkRz1vetMIQGF1OsCfbnKnBEj/Ze7MLRpj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920845; x=1797525645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=UxOLPgqcJlRD+58kBenihoCfYFfRtUtDr/ECb4rU7lXVjaWi9rweReJ27owtXp6anV
         3YX7UFXsBzjUviKXXkInZ0iHrLAt4O5v0duJi9B2OVBkFcU3jevKUlbkBDPlwBbqDtGI
         oK398agAJbo7U8qEhYTSAmtBneIdRcW3zRtGoY0XnNBUDmcPIk+2StS5jnjJT/+oS8Fv
         CJowOCrG020Oz9IzN22f5AAcBr7Nj0h23e5CJzU1UE22J4JSQq809YHfP0wIZfJ4jo9Q
         HIHBpMmT5H4uhn5WMenYYyuCrP2HAm6SJNDz3N+3SkfwoibPdu6PdGmNrPN0zYqFsC8T
         pVeQ==
X-Forwarded-Encrypted: i=1; AL+hErHMR//QgnCr0a2ZQOPaS45NfaQO47NYB05iLoXTcCUpfuPxhMqgIU2HvF7tT1f7I3QGILBKjRfLRw9r@vger.kernel.org
X-Gm-Message-State: APuU4Z+VlXuP6DWy4MhVqO4lQz8m8HIM3rhc3WMf1u8WdUJKOPcmTA2r
	VzsAMHQ5wi91hKtLBv6wfAGYWJKKZ/76hbHznN4oKr3/SLROu4HakZaNQBtUdqxajeU=
X-Gm-Gg: AZFdTZe93yPaegnr+pTypVDzW/QhqOjN+ye3j6IgVaQEkdkZ9UDL7bjpU3uFapUzvJW
	Q6fPM6cEvfnS3puxVDW7X8AJS6Bec3tVYS4ypeFMYaIkOta2NH9IyerAD7nc53icQ0n/2uZMl+S
	p4nHs9TRPzlci3Wi8pZkad5YeXiaRthugCTWOY4q3Mn/b1ebQMfxBRiTPQMaGRj2GiXmIhkHwxL
	6jKBENUKuS9vayL88Twfwi4KmHSGpx5yhxNdOM+f+iW4xpFkQdDjpWKXTJF8gJCQ3lwTs57f2wI
	J+c0iEpV4PoHrWgXd6UOjIzqBHVC6Ydzb+GFVxSQCybDQh16Hha14Ta+nBnq2w8c7uL1uyE9jR7
	j6aqYw+leKisMrdXG586FULc4Vxqey1uz1e+c0RoUCDg7dHPKjTCPg+oittOWEjT92MhbAKpz+8
	AewESfTFhRhtTzt7dvlz45m/AdfAA3KoAi8MWZWAQijFQExO2NiRI8OZ3qGJNc2xrSBE3g4aEeq
	JM+TcwPj38v0No6pdRGTYaFCM3P5cgQ2GXbE8WyP3+cIAm6K0tGRa7EIL1oG67gX6myyPigjxHD
	q9JDQt2/zKDKcjjnbnURoz4oD4mhNC7Q23Yv6uxUtVnxMyEZTXXYEcnW+3iFpvs=
X-Received: by 2002:a05:600c:c167:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc0ed48430mr115311085e9.14.1796920844728;
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2729944dsm1124515e9.5.2026.12.10.08.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	l.rinaldi@arduino.cc,
	David Gibson <david@gibson.dropbear.id.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	David Lechner <dlechner@baylibre.com>,
	Ayush Singh <ayush@beagleboard.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Hui Pu <hui.pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	devicetree-compiler@vger.kernel.org,
	devicetree@vger.kernel.org,
	devicetree-spec@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
Date: Thu, 10 Dec 2026 17:40:31 +0100
Message-ID: <20261210164033.645863-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260826094950.1088288-1-herve.codina@bootlin.com>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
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

Hi Herve, all,

A data point from a user of this series.

We use addons for camera modules on two Arduino boards, the UNO Q
(QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
that adds its camera connectors to the stock mainline dtb and exports
the same symbols for every connector: connector, conn_i2c, conn_csi,
conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
IMX577, IMX296, OV9281) then applies to any connector of either board
with fdtaddon -t /<connector>. This works on both boards.

The one piece missing was carrying /export/ symbols through
fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
so the exports of the connectors overlay never reached the merged
tree. I added that on top of RFC v2 (2 commits, with a test that runs
fdtoverlay and then fdtaddon):

  https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883

I know v3 will change the implementation a lot; I'm happy to port this
on top of it and to test v3 on these boards.

Thanks,
Riccardo
