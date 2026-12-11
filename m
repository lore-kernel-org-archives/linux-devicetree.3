Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010675;
	b=s3772E+ZMnlwBCwmbarQ4oyUMkpS/UWPqLjVUALEfGfCKku73abkMDpU2EdByhjRfq1X
	 PqGKLAd+jA5bsUXym57dhKV2Y9PGMaZrPeyhEUEvqihrzPLQOnoj0LKXebZhlMPAzBMIv
	 Is/D6AW280bpR9wmuVcyyxenNobffAgtOafoJR4Zcq4yCiXvDuCrWkFOCzKjMLtUErJEL
	 Yd8dkwbyeaUUIszOc+l0kLMAJ3D/meSZKR9wE025CeUrBAnP2xhPyNQ02PPXV2Db6iycq
	 a9Pv3+iFoFIzgLVW5kjBGWqezhUSZLAblTlu8pjvE+Kdk92lD5L9TcDQDxwb7yWqjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
	b=ZJf5LvL8kOV8v+CmXFEbxDSImA3FWTjAwNMOfBTNDYYw9VYc8MZpXG1/3PTx31c7FA98
	 bUMX9msperJ1phm4zJVEreJKY+LUyJeoYU3WuaNdaXtG4YXUYcEYIzWz2n7kiQtg+6iNN
	 FFItH64n+Unyc30VmRslsVmv0H/EBPk+XWR5Gpn8bW/GQwjiYG+B3OL/mLY0bicUO34ew
	 WvKzG/4oYH3DzHpnfOeSH5n5yMX56ab7mMFyeCS/4Tdztqf68ETK5dOEqmXFRMNPVkfwt
	 KdgZusGob7rTfqgvePH2cqCulPY3MgcEbI0t989Rsay0f86E/sP2iHHe9lgA5+z1bvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QiKf2jzk;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5611B606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5611B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QiKf2jzk
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so424623a12.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797010674; x=1797615474; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=QiKf2jzkGSdTRwCSx2uwOtDxOWOXi4jFvE+Hv2erQZsfla26csIddNxztwZWhEKfmB
         N9bMhTeq+69UO8G95PqcFpWbl7+84wx4+6BzLmML3XKkDXRXs73q20mqujuHjUXaK9Ra
         2CSEyEphMaFh6L2SKjDNTnfY6KkcqLdwJRecRH6282osqLoxzV93pJoqXvo0RFgfrKzX
         VkunbL7hYvFi0oQYZvNmkn2SWORU/R7Q3XftP7a6bquU73nTLMWOH2wyDs0AuDrla/Fb
         Bn7nr2XZcCtt0B0JsXO6LygfU1YG9jBl1GJriCB9sS1mbJYEWRgIkMTFjh8vC3lCA6I5
         fPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010674; x=1797615474;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=GsO1a+mtxLUhZyDDFtFzfRszD5J+7xhiapyD+JfgovKemudF+dBIhmxhVBnpbP2gRJ
         A4lQ+b9JdvhvX25KNUqoMwoAc1CgMhHUYNnfci0K7GU4UCW3Yb2zw7H0W1kckVymVTT1
         KTOlOu7ctZjpHGk+ruJIFWY4okS+KWQm5fu/B1N3cXZ1EzfajcKXt0YJ26vYr/uVCoi+
         eM5MLSUaLQ962KLTclvaKy10Nr4DmlmpyIyDfeRe2ErM/fCTChDUo+2qMX3g+Aujxn4/
         Qa+3cDnwWk2oWDpFeSSEmGS4K05H/NyLiNNck4JnvOJpLkl7jUmdi6G/2J3MUql+fwRc
         qOcA==
X-Forwarded-Encrypted: i=1; AL+hErF6NDUz/GO03ODyH79a8CVDXvbLLI/8Ux6pKmJSsnHuH4OrUHDN7ZICe/H49DFZ9KrQRlR2cx1bcWWM@vger.kernel.org
X-Gm-Message-State: AB4q+uGvH6nYEFJTog9asWza/yH6reEEpcPe3LJIpT4CghsBEcIiYOp9
	OPXukFZ5O+X6C9oz6QQtWVNIk37lO9XE5j3P2bhd1+wKSKiYb3JZ8hns6pi8DemLCR0=
X-Gm-Gg: AZFdTZfjkrjZEDA0bOzSzxPWFx9XiZAD5ng+TbY+bsBkcpJva2dgnYeFxYZTCxj8quP
	oQC99MRa0XScI1vowCdz6Tamw+cHCb7L68eADsYc6HDuDVK32URhYH7H2sEwy6gdGG6/XcZP2+8
	b76cuGODk0rtguO5kHDAHEvPnSTRCk/+RXRhr9Ym9BLhOF7+0V3mzTEJTokCGk3uZntbfSCAJGD
	1QCXOntDGOg0S4S9nZzlJEdA4SWyeOCNYOoPrw8j+HJRIyMN1220oMebJTTDbm3H537UIKijhlG
	/iWi0+J7J9Ypu93ayZ3ugoiJsXs/7ofVsO1nVE0l07L8pkdtquNewbgEcBs29V9mrzeqfoa98+a
	kycia/bamykNgNrx88chdXNquWbFA1fODz0pmWwgVsQgIbW/259tCmaGltEmdSdPkAMSHLUd20x
	+9V0bHU/gir7eJltaKyo0WlFeLdbqua83RcnIoD6vPoeRPrmErE/L6gNLD3AEXc0oI22Qa2GPWe
	2qxeuXYoFU8/Rr/IMHbNp+mEoVZjZekZdrI2y/gyD4X2Oxohai9aEINNVUIjxw3TkSeRwdetT+K
	KGPtBRZ4bAlDHvHy7ITelXCPV3lrFmRT3QjRMJaEU5jTBtc=
X-Received: by 2002:a17:90b:4fce:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8ba6e274dmr2479637a91.22.1797010673630;
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf5542b7sm4625166a91.17.2026.12.11.09.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Jiayu Du <duge1256@gmail.com>,
	srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 09:37:52 -0800
Message-ID: <7h7bhfn2fj.fsf@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun, 29 Nov 2026, Jiayu Du <duge1256@gmail.com> wrote:
> This series adds read-only NVMEM access to bank 0 and bank 7 of the
> SpacemiT K3 eFuse controller. These banks contain temperature calibration
> parameters and other configuration data.

Tested on a K3 Pico-ITX on top of riscv for-next (v7.4-rc4-26).  Unlike
Iker's early unit, both banks on this board have data (16 nonzero bytes),
the other banks read back as zeroes, and the contents are identical across
re-reads and an unbind/rebind.  

Tested-by: Kevin Hilman <khilman@baylibre.com> # K3 Pico-ITX

Kevin
