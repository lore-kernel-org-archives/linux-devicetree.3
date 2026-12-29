Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546051;
	b=Oz0kuiXPt+dSCM2D+55zBqMUKSbWpGUH+j77k1yN72VBrHwuYx6UXbrRl+/U5/SLO2Yr
	 Y4PC7JDTXJ11CGVc7k4G/9XlIWF1mQhtDbymiku1OZX6ljkK7ldfp+INvgerjF+SmI2BA
	 al8koEpwNt6CkcKxNqmCkuqvu1Hkoz4yT3diJgBdT8GZxQSD0lBVoGIqD60j+NUtylHmZ
	 fAowSzeaDtGeL+z6Pzyqxgck93m92f/cGps8v3l5PvFFHLXCj3sXk44l9pHjNsdxBPbNP
	 hvqvDW1qKesMFwrFvabdExKurK+ndZ7mjKVH8ykfsZvLaLCd45elCd13uy7sKX3GciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
	b=hvWQS2env9ho4g8oyX+/FPFbwTNycrRPW5z02C8t29a+iB/zF/6OjnOrRVuA9MNONSL9
	 l1X7hEznDUN+EtUWlYYEpy+rG4mLBbC36bcxGJNMUn6I/O0G2d7TJHHq+74qVntvT6a7h
	 gPeq2HqbJ66OvGaeIY2H8FA2PPRFwQRChz0Y7VOBz8tjakSYd091iQuf2nX79paI2XDkz
	 m3cOGvFCycSs4ioK9Sxf07vVw44Qxz18yzxg1QGBbsM60WqT8IPbZhme1KXYZ5yu28f83
	 8DDzYumCVPqVQIX9Rr3/7MFHPynZ6iL7XWpqKU+AIvURV1oXxm68Eso+f3WmFFFj78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B133606A684
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B133606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so5977011eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546050; x=1799150850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=joZWF+EJE+gSE2bbEpRc7h2BAYMCVQrehHkJUFk0nEtt+Q3uUWIisadniMt3MtFol5
         nxAi6WIUyLAhc6H28ubxr/wXiROb+T1RxOYFn56P4mrZlljeV8lnCtvxzaNX0TPQGJM6
         LvTjsnYx9E6EunYReuQ9hBbooWXvi6oAHawwMheO6mlZs2iABjS3I9Ji/BN/7KyeNJJ8
         DXnfkz/HFsCdUB+a5/fpsxCbahU/iq5OIvOWNW7bMSv9m/fnR1MUrcjqUKyNLHFP1YOJ
         nNi/8Oa+RfTwdlQE+fKqzs9ftiGHT7OwNiB/drfjJ1RgHAM2/LP4Y1/iZPtqLfAcgwbz
         DHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546050; x=1799150850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=TzNgqGVTUYMdmTUQ4ruZDts7h51XsUzz16PTYLHiDyp8WpGmp7k6MPm5T7N4+PLxiq
         PftBV2Q4ARDl9pYrk0W299pT5JP7r8YfondLYk6uC4Fz2fMd3g/vc2ZveZ4PT8eiSWBA
         KRSXoP//MZFXgZ1llHldtey2RRQOflWJaN41YsUexw2YQY2dabPPJYPXYHNLPS72F4Px
         8WdeHArbWtG4tn0qCEEKa4Rxly0U1QpmmOHXAo/1I8SJc+I2zIHBhBzpKQTqG1jqILE9
         7W643M2R5BINT4+i0e3EiH0Sy+D2GY/zaAtRSBVdRKTk/H9QlDJ2L3CEpcOBg/8BUfKw
         YKyA==
X-Forwarded-Encrypted: i=1; AL+hErHs4ZkjD3wlHO22ymmVr5uI4HXy/17aWPLRxoDiWt+IkRFceO82x6bGfkjbfzm2VXya0HT9FK/owvOW@vger.kernel.org
X-Gm-Message-State: AB4q+uGTjqLLZGQbBmzeEPlzuSAuE5Il2yumC8Wz/Nw2dmwtWzjqjvVI
	pk2/EIhD30QvLuIQ/JgmU3xfv+LdMQ8ZZ45qwO+uVPCLxxnEiSU9ETwt
X-Gm-Gg: AZFdTZdO1vulpWfix9lLVj1hNKDQU67B/Ts9tPYQK6ceDhEN7vIYBCMvlqwXag7SliX
	qz6Cdqp5QJnrMfo6zd+MSOXZ68+OXT89lBwG8RjBuaCbm/iUaGBOTzr6YZRS5y+nBefvA6fwoeX
	em1mVdAkhjMeJBuBLCkGkBoCuIIXemoSf6oF2UEVJSuI6IcK10lNfLzQqBA7Dt0uPwqfaAfhkVf
	hWHW+3F2gbIe9ib5LI7V3GOxxW4mkyWjAW1D7ozW31sg20PpJMZWSQQaACUCJ/p7NziNHiPJv7T
	lNbsJ6pAU6fuNvDGsCPrsUxl0Jx2dDVbwNs3w7z0+vW8kIWNXEa9f0lAsW4eh8YEFg6QXL4ZH2E
	R4LMxBPpqPmhdMsvRFUhTOBnAG8C6Io0AMdxZieEJjW6osJIslc5tiTasNntWnvsCqSJnG6qP9y
	hEeVRfQEAQ/DLmgVHAmPWZ0aqGIpMEJaWDOijYQsEx1jm/yyAvmVzsWP+oz5vZLbr4j08sO+uVv
	q9Cj1OfIeIwNb3elQ5I7mLe2+T3aga/7xIMLAkT/kpTWnJ04L2Msh4Y2Pg70pjDbxkzm310edDz
	/A4mzcAuTSdt2ruSDDgzxVbn319lTemOB+IbJFBo2K9IMyyZ8dhmJfnVIY6Ah2qkdCgfMuDPdj5
	BpgegTdEsxNs5JzkNpnrm/sfWIAPGfxaAEnVtVxrelZqOhFPVvtaL+XRLfrsYC9V/w7MAb4nqLn
	ogS8NEq51Dn0kwQQj7NCQJmMxm2yTJzzj6lKGDi77VBzhIvqPYZ3y9pRrZztKPaAEx8wLRdF8UL
	yK8g4YzVlxGGWlOS2nP3q3CVOR+91s9D3PAvUrnowEzr0KCGWeihSfi2mPDd0fBXsKHHGexwCDG
	+LPQQUAmADSGVSh4zA==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr25241973eec.12.1798546050240;
        Tue, 29 Dec 2026 04:07:30 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62599126eec.28.2026.12.29.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: monaco-arduino-monza: Add QCA2066 M.2 WiFi/BT support
Date: Tue, 29 Dec 2026 04:07:27 -0800
Message-ID: <20261229120727.1510528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
References: <20261123-monza-wireless-v9-0-450d7d764aea@oss.qualcomm.com> <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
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

On Mon, Nov 23, 2026, Loic Poulain wrote:
> Add support for the QCA2066 (QCNFA765) WiFi/Bluetooth module on the
> Arduino VENTUNO Q board.

I tested this patch on an Arduino VENTUNO Q with qcom-next-7.4-rc4-20261213.

Without it the Wi-Fi card does not show up on the PCIe bus. With it
ath11k_pci probes, wlan0 comes up and a scan finds networks. Bluetooth
still works as well, hci0 is set up after the firmware download.

I only applied 8/8. The hci_qca patches (1, 2, 4, 5 and 6) do not apply to
that tree, so they are not covered by this test.

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
