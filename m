Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214208;
	b=HsgOugOQR5HB5kFABQRXa3if3FaclKRDHNL/Ufo5yNwWSdZmRh9iDt80w6D9YYYRIMYv
	 Poxv3xZw30YYtaANmzV1RDojE02QnnV+uTpdV3dRbNvNqW/tyVUw4Z/dvkYdiaXAorkfb
	 vJT1FpbZGxb6a42mwEB9OLjZy2jzqnO4DeOcbDkQ46kT4zv56Vbr1zivyQd3x6cS9VY2s
	 eSgYzuo1egYXxDz8BTL14N3xVS4Qp7pwIH29jeYlaYavNLW9EdcaEH1PXfP2ZnKQrRHKH
	 kA1HZDNzQm3NNG2QGwnEoscriOx/YwFp8hHbWDadQgLZdJ4iKVaTajsYWxLkK5O5LNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
	b=SRVoGCo4YyqH1faovH4FJcZQWogRdnnRx4ZHlg5FSUbV+W6sjrd2h34FrHdxCWS0Z2/+
	 aWclNxmyUGc5osbutnwTELk68wCtHSd2LU66Y9eDwsZSzy9PEExroTvtT/wPJSDBBnKpq
	 04uZ3G/qacO28XFRPhK0raWF9tr1OQ6bloveBXcD+lBgIZTRMd3o9rLq0/QvquGXy5055
	 KkQ3zJdCweys6d5FacvQb2Ow9sKFKv+7VxNb7kFJC3qi4NBfmwtUlFF29pGPWtTFsKgJB
	 NRQlqwkX4qmyq3d4Mw2GOEuidX4mb2Mn8HBOdgVM2Pg0AYgORBf0ThXyUTPs6oasz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWzYRfl;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A141D606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A141D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWzYRfl
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57e4bd7fb1eso919766b6e.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214206; x=1797819006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=SuWzYRflUWT6YORNp7qdRKiGNURj4DgbPktGwCQsAUvIcl5X4zMaCuP9gWDgNQsLaR
         0BwJ/JawEwNwH79vN2EcLLOz9E9aGJG4ZbbnMwVRPuqkX4fV4ZZaeKMjKJB4iyZkBTkn
         MaFdmgOfvuWBOVx0/lxTpEeyl0fTzY+g0g80gonenQ9JltQpCpwqnHgqRavdpDX2V33r
         Hhx8Tniq3c+7C2TsX0zX1ts7aEivr2/9npS0jxx/9gfQ7cSyNiWj7ylrpi/5wbAZL8UH
         MtJpvH5CFQDZz3H23L+G+lLTJh1Ug84AOiHNHxsKN6F/TeVrnoZWy0YxQVXq1EYYmhjh
         c8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214206; x=1797819006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=E26QuMzsoyOPmW0QChDde4zL7SV4q2XKmZNCoU2FTj58NgkuAj6FrGVwiyma+6J3Q/
         hyWFDm8L5nFNnKtJUwfGG7lXqNnwTnV/ml4EdWnK075f3pwHFvWE0KougpYtO6hJtgT+
         AtQEzie5h06uWUn/wxpR0q0VNBsIIZBup+9V3yX2vH7nDZ2jamRaPZkjU45Rx4PtOrSg
         xfgMbl2eHVGttxBZ/LhncKViG3rE9VlLo1FfswYdVmcRP1cfcWh4UMoO1EbFC5dO6yCM
         wp07a5rNI7lhcUF3mauV05w/VNcye3xzOeQo7FAZ0L/NuRkSP94wsXxXU8h2CdYLEiX3
         JHOA==
X-Forwarded-Encrypted: i=1; AL+hErHWKjS43MP7+GGoDyMlpQeN8b62YJJ/t51QpoBlcdIcQVRPsJZEJ+tVb4WO3JCftJSsYINDai7T23UI@vger.kernel.org
X-Gm-Message-State: APuU4Z94NXNkBq+Y8d5edzjdZqNjc1v92l5XCtIUn7o7kk9gB+sOQ9/H
	RfDUgBKG8eo3Ns8HLwFg1XKxvcJLlOIY+iGZMH9KE2EcGroaCU3i9i+1
X-Gm-Gg: AZFdTZeB7T0vYjdhd8Sxzu4k0SCtIaVMxP6fA+1M+61OrN58aDx5X6c1BSrBVykn3Wd
	oDGwVlYifiUFzlTxMDMw2+9LklA/NXjBlVH2Zo8NCHVE63gL0fafV3prig6kAvQBKM+2njxxAVN
	TRsuBYKRP1j+k8tzVj3RqeKyOLqqzRq7Z/qFkT34VHQuIj67hjwIMHWwZ0ntKwJRAxLEIVbZ+7I
	STy76VXVuOWaGULkZCV73IzRvcCMJ154ad9PrpWkefxaTn5OZfaKfwV/hJujypfnAAyF7vBURt3
	BXit15Np4F2jtZxy9fu7o/7mXCdsG5pMf99kVeZPdPcu6sTYmbdtr4PhpkEABaFQQ1FaPQIBfuY
	xwIDDmKT0Tt9FtXPgnrq81y6nFDFLYZFbUPBC1umJKhEzszGcEhadQ45lUMEejMCh4g+mW/SyJP
	1c9mwLrxgD7vLL82jbEhMNF3chxJnVATQZV1uGynkaTxOSNs30+cbTTt0gc9OdEdGBMtbjx/8DO
	uNVz2DPnTLKEfG7dRAvPqFklyIH91rNvmeEgU4STcnpJpaWRwXfniPPBcJrQQJrtqvGnDlwcAVN
	y8OVPeh5Hwg8vwtHJp3EPk8pZmIEuFzYWN+gqzalfufAYPTpS4aU2tbCFD0PMnLPTEIUNqukVcE
	RT1QrgwjgwOvmoIeb6A+i/GV35QwwBA==
X-Received: by 2002:a05:6808:1b2b:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57fedc7c8c7mr6556218b6e.45.1797214206649;
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4541245b6e.11.2026.12.13.18.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: gaohan@iscas.ac.cn
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Samuel Holland <samuel.holland@sifive.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Anup Patel <anup@brainfault.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Drew Fustini <fustini@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>,
	Inochi Amaoto <inochiama@gmail.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Yao Zi <me@ziyao.cc>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	linux-serial@vger.kernel.org,
	Han Gao <rabenda.cn@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Sun, 13 Dec 2026 21:10:02 -0500
Message-ID: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
References: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
      commit: 093fbea62bbc
[03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
      commit: b4cfbb827ad9

Best regards,
Jassi
