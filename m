Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027776;
	b=1Cg2tnRVM0SJ7PESJvmgmOb3zt4NWXItlHT3Y4ur84XpkmTsF8+NaqMQBph4h/HVdgRB
	 YASMzY6HcFY9Uw8AtsT30R5FzOofx1LIjxfys1txLYpZJLvtmT0Fle8CbGm0ujuIXS/VT
	 7Ia7gTmrJf6Ysd/F8+Bxe/scSJBq/YUNX0ah9BERvO4BFE17Z9VJ1ede+cItUNGDGElW3
	 7eEtpBrRp2omDTnAeRubEjUTe9qYDtc0zN5HbK3pKC3E52p621EWdfKRUB9tOn4GC5Inu
	 7gdCf9gJsvEbkhubiYXpKykpfnzroaQJPc72f2UX/P2Gep50yYFV81JCLhMhw+VqIXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
	b=Leui5Mq0Tq4ChlZgOYndD3qMAYu+BCcL1q7d+OOqJGgyHE0vhghht2d5ASgvlsSD29pp
	 ECVj3cy4ogd9nGbN5Y7M/5xR/WXiGjQRAYS+JAV2zrC7/Yxc0DXDIEp/c7LHLbusac6fj
	 aiCv/fGTFvfZO8XCXwd6/s2daPI88M+5FR6t8dAYDUnI78sIkKFXtOCYafOMcIbBbZoQ7
	 4sD6N9cQxTc48MFkLBvf4X229w8Nmy8gXt7GL99nYpyIJxS5Vr8wi4Hs+fHlCBIB1/sxr
	 9/9UyTMYqluuxbJAMJHw5SKGqHNEGFyT5f+Q4SIH+4ywndInZwXHqsK9ymqo5WOC7/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0iIS//9A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700A3606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iIS//9A
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so676135a91.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:22:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027776; cv=none;
        d=google.com; s=arc-20260327;
        b=TB9VO6wUHIHOcXPaHduHzkJCOOmsKomBUWiSre3IzNwKZHOyDf5B4C6nQV+DlKGzt5
         45/8d+fVJg3F4/8bDcnyXNi3AV5a9oNIRd/OWcVujwX4q9gM3h0E+GKF5MPT1IQrQLMi
         yykTEvYPGqmRG+Jh7Urh3/MISt7LEoZLgnaGZhMSoI9zN7x8AKyAD2Y3VwF3TWCHBeuG
         nSl8Bu4q3UUWUUDrM8JFlOeyl1UMFJ0R9FX2DYJPfUCNNoqca51qSyIOUcV6RbJZhjUz
         ZPU7Yeg0ZWTXKPfPHbVizjaWEjmaPiy50HWI1TRuAf6nBoRv2QbBRq5h3TybJOun84cH
         jsMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        fh=zIKS35krO0SdzRZRb5riKLN4dHxiyAXEF84IBU2Dyyc=;
        b=YoKmE3pJjtRRVmaLlIb9Vx8Va45SR4adnBFr1MegOvWEMI1PKpjCsVOKoikH5AhrH8
         SdNKeohngPLFv2S8ZOSOHhnAaPolj1CHdWHttpTkfekDaLs2iTTAr1sPvdfrTENyyCqB
         cKCPQmA84ElXHAz7M7Dqs1JyQHcc4iInWU90SHEspc9/fBK5sKEWWwuOXfuZHrd64dVl
         m+LZrwICgNOssSsojqt8UN7Ofe4QFWtthiABrcnV5oA8LsuPtU5UwPii1WvO5VIx2jb5
         WnIBH9aVZW/IIcAvC+zDD7TmYWP9gJR90QNDhrDmXvtqogTchDcuzji8gJrX0+RvK7Xv
         46Og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027776; x=1797632576; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        b=0iIS//9AxXFs1p764W0AjwejgCm3K3cSVxKP8eJe4tyICq8HJkGe/dpgsXBpU18rqz
         guySvyyQGQL/OXgdrgrF9lfZ0IoYOkkvXt6ACfcSc4ANhJe6mSc8uyRvF3i9pRV2Qv7d
         RSIC6irJBrppmcjAhUyvOkRwz5JNEmXOweCNks0j5qM6LEuMgYazuiRVQ4ylyrCdeC42
         oGHjZV+dVqUmcE8Wq4DaZorunLtXiHSN+vtozNhQgfCu6CubukC187hEAoAYQKqBC8Ok
         HU/46wUfEW3QYuIDE2tr+BKLjAYEWzCLKn1uNrPHDO0YoTNbBJGWTJD2qg8y7LLvLrQA
         RVqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027776; x=1797632576;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        b=IP/ie+wPOnOGf+4rw7mEWh8I5v5cA9mlcyBGcEP8IBi0D8X0fG4whvgKs/j9+d3dCc
         6WrDoGvPqGxwD/bNANhJgWRIlEs6L67QKxxV+NrUOvCWhXibdHkLtmfH/Z+1VjQXdf3r
         jXBJDRGxKzx4sDfpEya6A+zZ3jxAkFPD5CWuLEIGinJek+JkkT48kTYosebc5Zs3wrYP
         fSPQ7MDWA3nYWGzmfB3URl2qhT9JrShvio06kfWlU/7yhAMuYovSrwA5ks93YxAyKwPj
         doSFJntEW/GjP7qEdIulfc6cnLahCeBQoB77wX/jPp8Fc6IrT7cH8E3M36Fn2c640Atg
         9uZA==
X-Forwarded-Encrypted: i=1; AL+hErG1GtZLNj8nMSzvlU+Nsb8qmqQ0lTVvFNK1BfyCptVxy36+gfn5iTBT0p46d+n91aE4sN88QPIbhian@vger.kernel.org
X-Gm-Message-State: AB4q+uEKXd8MAfqoQoj6rkDCzaA9f770CykXPRZd04oXtrtEQkj1ESBw
	HPVN09EEJ4tvDKvtIEWQpHlaK7CF8JCxx9gVTKD7R3337jqnkY5Oz96jkIxbRo+iQQXvXDurDUj
	6urf6+cOaGB+SuhWR6IePCxcA9YzwyyQ=
X-Gm-Gg: AZFdTZdPYo7JZvXSJOn2AeAc9p3Ihkq8DYRDv8xmVLRuUhqVI8g0z/dEeW2m6dPNAfS
	glSFQgjwPjlvaHAm9cwXsVkuQDEab1DyfHqauSWVS+b7iguPlUXO1GwHqZ0Wj7s467jVhHUAtDM
	TwL6bvIUaZ3pDmZ09VQuPUhLEwnPQ3v/Hg1zOB0GwrsOFRQAbERBeEBO913e/oXJ4uHGZpCnWit
	TVJHsALTxr1elze6MSONirU8zzwA1TBguKqZdKhkdhTlFG8H9PGOC2nIzXUtRs/rL23Lj1AmLhz
	J5lLs/lvVJDQj0YC1HKrbTAJgYk1Gfx18D8hFe5u+0roCFO2tYuT55nkvgzelE30a4Rgsl+Ztds
	k7CqcmlyIfbxAZCr+w9B6sjvVejXz+HcPpUahrT9zcOrQsA/oePw3A0ctB3p8V90dQnvV3K93dS
	3dWxr+TcAzQRWGoszkIjw3HjGM1XyMTX4KwLhLmerWj1gdvfmfWnq0MkomSFipl2sVNGYgwDq16
	FRqRw==
X-Received: by 2002:a17:90b:3f4c:b0:3ad:7f4d:2839 with SMTP id
 98e67ed59e1d1-3b8dd73a424mr164626a91.14.1797027775806; Fri, 11 Dec 2026
 14:22:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com> <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
In-Reply-To: <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Fri, 11 Dec 2026 23:22:44 +0100
X-Gm-Features: Aa3M54rgomeliz9KN1OJAOwHd4Li5mDQxfXmqd9ICoNlbyGfBeQOG5_v4PgtR28
Message-ID: <CAPSPb=u4nsfMSKJPg6MFRotQ_nbye50iw5b9K4LeAfHRmufx4w@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] arm64: dts: rockchip: fix hdmi on rk3588-h96-max-v58
To: Viktor Oreshkin <imselfish@stek29.rocks>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Viktor,

On Fri, 11 Dec 2026 at 11:52, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Tested v4 on my H96 Max V58, on top of v7.3.8 (Armbian edge), in
> place of my pull-up change.
>
> So SCL had only your pull_none override, and SDA stays at the SoC default.
> Removing the Schmitt trigger on SCL alone was enough for my board.
>
> On my 4K monitor, EDID reads reliably, including across hotplug, and
> both 3840x2160@60 and 2560x1440@144 work. HDMI audio (patch 2) still
> works fine in both modes.

Excellent

> So, for both patches:
>
> Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>

Thanks a lot for testing.

best regards,
Joachim Eastwood
