Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039202;
	b=Yl0aQoYl5cgHZZjWs97ReBQvnvx8OcP025e+JXRrXsiECBFWr49u98bNWxuPVYk37rCl
	 3u6+RIbTHD72xF3gbxYiHXbe4CWdExS1TrV1YojIvY8XWHISwwweEJLU61Y/hkYTZ1+/I
	 o+ICPfSRZ4Zgt8TkJk3JmD4cbUf9CQcaN0n/xQwdNJ9ohu0AYAjCHwSiMtQQyzwliaXyN
	 kKe1t3AHFtntGE9Rzgi4ZzwowqBnFOIA4Q99gW4evH8ClMEKXzQCdU85LVdLUBu/rZQz4
	 Y+QNwgoSgA4VkiK/tRB4dzgNAf4zrco7SLYltHhTTuf3MPtEvg3iZ7fBaVFffIxUjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m2eEwlHir5AD5l75/8feiPwt7MVfg6xO5Ii5c+xssHY=;
	b=akGgJsfTcTF7zvmyNpvj4TZj8AC8P5w4gLUjhvdCovLyyTVmTW1yWFQke7upRF/Tu6bA
	 gLFa477O0E3AwjD/fnr155Si5Ni0TozomqTM1/LR7h0p0V5hbJbR07WPdSvQCbe2bBsvW
	 C6pUMs87qR/FHAZyBv3wlrla0Dx90YcaME+4CBMzZfnDDA0qPEUEwULWGXm1FQT4yUl+i
	 V6xMNhNADOWgOF+EUbE7nx87MzRwnH+rqFkZtjAmVvOSH0t++nf54j644hmmxff2O9Z/4
	 KvJzXAOm8pB6g/y3rCSx0Jlo8Q5Snf8vgvTzIgTmQGbr/z4Z2Orv+P4b8hg2/hVQpkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Efzl/KH3";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BFC606A33D
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BFC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Efzl/KH3
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so71481095e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039200; x=1796644000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2eEwlHir5AD5l75/8feiPwt7MVfg6xO5Ii5c+xssHY=;
        b=Efzl/KH3TTy0TxU2I5Lt5L2HW58e2xHtCYV6N9e1pVvsYzBVgKw3aDuUU8sh7zGlKo
         nCrrk0XDSlMsXq0W1J+tPaPP4uIZp8975/+6JzWVWyOhnaBNHR0aNDyeLWB22wpuBJ5j
         Kq/OrTwS7uMBKNDdwH9d0BxDoRc2JgeXuNOOHO7jNjHDPuJasyOWwa2QXS2qONNrj0rD
         DxodOVZqhF7Jnox6G6R8BqGpZYYh0+SbUyf/bRcVhNRUAGCrucphRUxeiYD+wfSyV9jK
         r3KXbImg1eKhxTTlksDr6eWDFIR7ZGOFn2FHZTXBvKP89EnyQs297bioeelI8+ABZZlW
         dh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039200; x=1796644000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2eEwlHir5AD5l75/8feiPwt7MVfg6xO5Ii5c+xssHY=;
        b=QcuR1I9F1CJ++rqZe4D8STEezXzyy86X1lDMCnacz8s3Sk7GrFbJxFGbKj5V26tVcV
         0msG7ycNIw/caK072sb3eKhZ32ic2fG16R03M+cZRiz0MfYTyUX5ArDZAEO1/cA/Mwi/
         ZwK7JJWNPLY0bL3pJMBKYsZQ+kIAM/Xk5e/PyLdD94UylpuBucugLuzwW8arBVl0uujV
         ywhymEl0zmEHgRDLzomXog51oyQMfjW9e9ulTKAyqNEKRC133hUEDrSvoEELsANLcBfR
         UQHtP/3SOCZvlNOlBf8OZpGWtz2i4dz9ISLvAsLXi0g5m62kwssveucW9f2+ExCtqcTL
         TBrA==
X-Forwarded-Encrypted: i=1; AL+hErFCyq3olrzxy+ogV6eJWPivwWdHY9TRI12gZs31dJVstgmdFGUSAgFnDnxHOXGy+xAloYs3T5QnkgOM@vger.kernel.org
X-Gm-Message-State: APuU4Z8rPgWUymsmowx0YglbSK9Au0na6NJgMdL1wXSe7DlIQXWXL2Sg
	rs7DJoR2r7Z2YghooRoQKIUjBzcOyc0l+I0FmbhcR20RKoVzsjcC7Jbh
X-Gm-Gg: AZFdTZfFwXxNZyQWtgg5bbsvffdpjC3NXgvOllpaGamoU6ZG1fjTUzOJmDMMXvNU47r
	Sw4nvmVfDwIIMhQKN70STHPhIlXQ8LBzLTluNyDP6l0rolokbcO9WY7aN44EeCkLJhurX8pJy1z
	QYa8FHvrNzWH412tghyIa4Qc+acDwIMqfBOMWHVXianqW+HgWUmbeusdJhLt1VeNj+GXdfSPDHz
	BtPcTGSZAPVWevqAnCwYMfl/eN5lSGXdReANiQjS6f31IsNtw7zCCiCc3tiUzecgjf+pVqOGfq8
	INN4C0YiXk2NJKh11kAtZ22+s2TA0JmMmsSJswYtap17C2mcGQv4ushpaGtTKn8omDlQhOIN3wJ
	k9Bv4p+h4xP+sZ24T640fZZOeE0XVoCjukqzioMgKjeMbeyI3O0lpuVrm0tJz2OVfVi6znIN3DP
	vs+5JFtwfrQHHxcAGBQaefJVDXcfahtjf6sFA95Phx50ofzIEYrimdA/LhHcZffZ+Zf74EekeDv
	iM3ylmw8MG0IZrbD27RQqcRElaeHShtkIdOkIIFI8gFt6PuVzW53sdNJdii1vh5UWfQcVM3CCEC
	L91e4dwQ89xqLFaO0OzvgLbxyYEzDCX7VCCarQtFQ3EnWRsDLKh7N2kua48TXvKJJm5Jswhq1d5
	ZNBntf1ghnC5Fha/nM/0Ut5bBQ+t9MsHyIO5f/6k9F5KKVjEXudSzz5NEbbVqhYLODqv2cl6/3E
	BQRBlWQCdgERlne6HFnS8=
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr843586065e9.5.1796039200200;
        Mon, 30 Nov 2026 03:46:40 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:39 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 0/6] arm64: dts: renesas: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:29 +0000
Message-ID: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

This series drops the 'snps,perfect-filter-entries' and
'snps,multicast-filter-bins' properties from the GBETH nodes in the
Renesas DTSI files, as these values are derived from the hardware feature
registers by the stmmac driver and do not need to be specified in the
device tree.

Logs:
Before changes, https://gist.github.com/prabhakarlad/5d2530c2508e68d865507aab7f680f07
After changes, https://gist.github.com/prabhakarlad/a4b871a72307a310678c66b803456949

v1->v2:
- Updated commit message for patch #2

v1:
https://lore.kernel.org/all/20261125121448.180847-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (6):
  arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
  arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
  arm64: dts: renesas: r9a09g087: Drop GBETH filter properties

 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 4 ----
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 6 ------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 6 ------
 6 files changed, 28 deletions(-)

-- 
2.56.1

