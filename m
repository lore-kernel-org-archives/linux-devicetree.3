Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061540;
	b=o8rgjerAy5xFkGW2g6VxofJOALTs5vVCDoje7XdmjDlSL0cvZWCvN/1t+mvIPM4+tx5w
	 D2nZQeX41N0UkTGGURUkoRpYmKjIEtWUESOH12EE33SVmWv749f2ny41NRNmCSn9MAXYN
	 taG3H1pkWZoL2Rizf5a6OcG7WsqNSZ0nO41Ui3yRf1gaAqLpNKG6WKfiRR8FCZC62p6iy
	 kjFY5p5GBQnrFB4KWhwvP8fVqyMLKPxl9T9KU++/lj/IU2F6NiuAV+jwZ5L1ONdPv8oKX
	 yLImPuyi1zYTTbbdbZ+GO7S3lNN1pg+8uWafED82KR5RO9MP9j4HymA6IVoIz2+BXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
	b=I7mL6td+hDefQ543IbSBffyawEN63fIc09/EiH9cm7lQM8r3q56+XE6HglpGFSCJNRqP
	 /U5Tx8ZOpNsOeRLxpuc0ENiATvOYWMJyr0gYyZMx5bz0CddpyfgCklHtLrv9mxzlpsbCn
	 vG+qs6fj8TO1dnOV0iMf3wAzgb+zJy+x0cb6I7ze3x7XJeRstr3zg4C145h0TqF4+x0rp
	 yOf6FhQhwGk/58Z/H/ZEW3E05rVi/bnlsT+zRrjp7FFugKjDj744KW5vPlwLQLC1syP66
	 m2wjyu4XJFsuAfTxkkKL14rWgMDy9IaH4pnfTWQxGydXANvNnfylQKvCAhVET9LmECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swb3ooHs;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5FD606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swb3ooHs
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3557098c88.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 23:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797061539; x=1797666339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
        b=Swb3ooHsC6JS2jCNnFW3MrsrZLDMSDmZbnVTfq5NwaNoQR35USbTZ4PSGxOhI40q7b
         G9PknPrUuXuTpg9ooU7IZ3PBl8HPWnSvk/xen/RwM0amQ/RnZnDb5IhQG1XJ07VEiq2G
         p3jkNGNc2Um9B32HfhXM5k75N3EVHpap+0IY8JAUOFWtEoONwpLNbCej/NZvq268bvcQ
         V0RaVLVpc/zoFYgRfgvqevaWylKNjIH6oV6uoNpLGGwLoOkkM9d1pmpZdG6BwTkEtNNF
         lZFNaN1KnC8OVJ3RA66bS6YPK0h0GKY64mg9xADxz0+JPaMcgkJrYtVxegpMZzjdLEQw
         7FWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061539; x=1797666339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
        b=Y2F/nYj4K7K9QgJnhjrPC/IBK/JNcBuSGkQ/cGgspAEpOHlPEgDiOMo1XQjG8NAVDT
         Y/EgCEWMEE3BN4vL1mtKJNCF4QX/b/+fcbuEQ8h30owAgtA62QFdZ905PySiOjTLx2xA
         7kZEaQ3CMHCo/+1LouPnx1ObtudmfrFX+G2vaV+YKqDjQS8ZNBSTUvTmHaOo/yjFUFgF
         jguiT+MOw+UNV715g2tvE+0Q1CFDktPjOHRp1R319hE0bF7M9ojDYGmGBIqHc3NZ31Ah
         QmJiXk7EVo5hMfGL0tTA+FiqSK6PiJNS58aPfY44M1ORjLhjzCRzT3eEMNE7KmXxoqtX
         C3Dw==
X-Forwarded-Encrypted: i=1; AL+hErELL+ISobwGvd/O5wcwDMFhJc6HNv9j1Ia1rbP+MjXDnbsvkCKtnuxv8PoZvXukPGFg1cZ3pbGJTVBY@vger.kernel.org
X-Gm-Message-State: APuU4Z/oS37990+T41vmJq6i+4pnBQS4Pd30fAxNFtkIJxIkZgvpXNQG
	qpkXuLHDHjKEeo0PdHFln/wjBGUKDNnrgwFA1ieRNh9TgMTx3xfcNJja
X-Gm-Gg: AZFdTZdtb0xNlrM/fniLUNiz8J9dIs2sTnRxYmhcJRfXijp09hsBD6LdBySM+Na7C0w
	iDbXVosQ8Bjp80rOLYHkt3XFTB6WVE4GTT/sdoNos2mV8i5K0ArgvXOuWd7PzZJPkiQjhZmHQqy
	KvBUa62qBlNA4W1dtbe2Wudn7xaqE6adLD/U8exRe8h0guKPrB6b2a4EnHvmby0yNjgAie8RIa5
	hCggqdVbmp+HzmDv91wzRL28rAMYhurx6zNVhLr5+LN3SkpMvCCOgA6nvVzAzbVvoKkkpRiq4kW
	qnX8hwpmVmH6F3J9oqLPJXCFBxOU19FfWP18c9k5GWxM4aVGNOupbMMwG/mOXyFhudz/le7elAv
	tSSJN2VHBa00kwLYdEVlOe0MbZgxo2JtwF1aDsRL3n5ntJzyBEzyf+g8VWKRfDH92zF4w3KRUF3
	dsXTVmBl/liJUdoMPVb2Y/H8tNtwoarMTYHc8WSyYWcBqsHUTReYk/rKVRvvg1pCohzbVKJPiSs
	A9JNd0nusP88IzM4VFzNeZwDKWeEpfEanXzZUqabqSFdw0BU4gVXP6evnRXl+yo5yxWouSfNupQ
	WzBE7lUn5f4tZFighqDVQEYLP+MwEoAvI61dL9jYY/0CDmjItunwAUk7/2tgtdoIcHi5Z7My6r4
	87i3739w=
X-Received: by 2002:a05:701a:cc90:20b0:1b5:342a:e4f0 with SMTP id a92af1059eb24-1b621b875bbmr800732c88.6.1797061539545;
        Fri, 11 Dec 2026 23:45:39 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm3579469c88.1.2026.12.11.23.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:45:38 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: sophon@radxa.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	abelvesa@kernel.org,
	dragon@radxa.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
Date: Sat, 12 Dec 2026 16:45:24 +0900
Message-ID: <20261212074524.3544285-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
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

> -		video_mem: video@88e00000 {
> -			reg = <0x0 0x88e00000 0x0 0x700000>;
...
> +		video_mem: video@8fe00000 {
> +			reg = <0x0 0x8fe00000 0x0 0x500000>;

This patch reduced video_mem from 7 MB to 5 MB.
The iris Gen2 firmware (vpu20_p1_gen2_s6.mbn) requires 7 MB; since this
is no longer available, the process fails with the error
"firmware download failed -22."

If the Gen2 file is present, the system does not fall back to the Gen1
version.

Removing the Gen2 file allowed iris to boot using the Gen1 firmware
(vpu20_p1.mbn, 5 MB).

I tested the above three points on a Radxa Dragon Q6A (QCS6490) with
Kodi on a 7.4-rc6 kernel with this patch series and the linux-firmware
20261124 version files.

The problem was investigated with the help of Claude (AI).
