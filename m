Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233245;
	b=iff6ShBnPzdMJT34Fg/oG3iLZZcHWbFQlT7xqmXgcL0w/UnH/TyAaYHo0z38pInK+alA
	 /CvAX87u9asbncP9zRDpQyVk8rwtHE6eINqgNEMHU7mAhMjlAxanMLFN5V/CMaVjS7Qk+
	 MinCn1pECCLXIHvOteWG+wMlDo9zy9C/wkpnWZnrpjFYHMBTH5U+G0SyPrfhi4IhEn8XU
	 vBiuBJ0zcl3IbuVsEHFyz9eWk6bUXE3D6b2BxUC+R/iJ+R6esdDJMdeFLwPlOsS7afh05
	 1KJLsGbAURutw3LA0pcIvL6vw6+18PB6fObVLokqKTTZsowvLPwTCvZPdEwXPQn/mjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
	b=41o2bA0DPG0z2pIIQQJh2k7kYsg+ItbWPjmh/BIG+GoHkAQ3jbM3Y1VRlMYjqQ1gpadz
	 VMltvNYiRataPMZRFXeilIZAicrP1QGFo0iWOpBiN/pnzTPEGPVaB2dkOVBceOEK1k7Yl
	 4YDgeMMfY2vglPJN9j27QcT82TYOZxTzfx/Ei/s61O1WuOfTE3o1kFYQQPzedk1cZrBDd
	 TcLUGxiRskfeOBDkATM1m3CBbRgIFkzUFCHG/QwskP0Ce+Y+YSZxJ4L1EI35oyOJ1pCI4
	 XFAkEw1cb3GMyOHfumTtq6xI2e/nmHpFQB5htJfmF9fC4Rfp2iU8WLXBc+mXCWRfd6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qpb+J2cI;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C5A606A6AE
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C5A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qpb+J2cI
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ae474103so433476266b.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233241; x=1797838041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=Qpb+J2cIFPMlv/24JGc2SXUT06d20TDMTGTyujjlB4Ab9bOfHNWXQZpqgsXCzf2eFx
         LDMgGwKnTBIXymtb3o1ArXlPV/eXjmPNITbMw2AclAFZtc2Mv1I9A6d0P948CCtDXSpd
         qGFVivDfedRNw6FDUJHLJDomYxrMUJ1pY6r9wVqvSZ8Xdp7br8tUlJF4e0br6E6HeC1v
         HrDMUwkADzQ2AM093pX6k9NlfEfjCyuL/qG5nA92ZHqj8BQ5WReGz3IhyTHCF6hkFvi1
         aQN+GfhYQ3VJ4k4hcsqc0SmcXhg/TvU0/qRaQdVPlvq660I0dbNMvO0uPjxFpymN2TvZ
         fmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233241; x=1797838041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=pZhivNEkhsDT0QYogtmAaT4f1qR4I5m+mttG1mgCmLbHYcnV3OZM4BFKWd/dIm9gMh
         7qV9L7gBYGhi7xmYrDmoOigoe7ftq6LrohFj6xEqDy2KgSRuwFCla9ClW39o8Lg06qvP
         xh+ql3d0ogCEnLzn7Gg8KlGqcp62g1KHNYprg8jUTgwW+P6uvsfPFGUP3dcSI71OHmvU
         xQRxwXaihQmmpGzId4zkU8jwS070ksyL1K27l229gWuLKHawOZrzdsEqBLkbJh8RqBNg
         sU68CY6ZnMD0OKVdERZ67q7ezq3ARvFQWPHhl8Q7jvypsK8FA0j11CxTWNGIGFqa3VyL
         wnbQ==
X-Forwarded-Encrypted: i=1; AL+hErGXsKxaaDWv8pqL4oIw2Q5agV0VAfLSJ1N6vOQh8nsKgfyT7NsoBK1PBOJ8jfuazKHRfKUYzGHrLJTp@vger.kernel.org
X-Gm-Message-State: AB4q+uFsOVvho1QFWtUPCbMf5ocu/tguKfhhIPwuaSmKLV4t0gaW/P9b
	HRmb4EfwYn6bGWXHZvgkqZ/HmgJP4ZGZBDQsHohmYNAj2bYvS82CmDll
X-Gm-Gg: AZFdTZdmsHWNvoP3gCz3Jgs2vjePbp5474dkVYVLgspyAMTqd1i+9wK4zz9mzmBydNh
	/jupzAoNto77tA2R1fzGx1v/J41FYnf8oLkdIqBK2SRUwK33gleIcnGO3OjWg13LQ2TwAF5MmaS
	YTjNECFlaDcLWDpF+K54RAlI900OlCCGnHri9rvYHIaMZq/ClFnZ5jb1tBNGatukRBHgX+FyGe1
	/06JqH6Vvdb+ZjV6b3405ZwezooNuCv1/5uqw1H5ONOSnRKTgnKuyU5+8i20jk0Uusk5ThZ/pEz
	Nx+ibz//t1NMwbBOKXJZsMpkha09mppw50X+iicQWx0WCx+rMEZYhtRF5zohW1x1MgwNrxCsX17
	y+pXsMjiJjvS3Fe2Z7oqI/9t+LR15CsBqRcXtH/4XDetMjWAaI2wg08FEmds2DAD5nmAzpK2CVc
	Xu0DmBHyKRo3pg59fLN8IDtqSmZbrGp9lKfi1FkyX3mKN+wSY7m0V7wGr+6n9oH4929l8OmpNYq
	grRdM/qgqCwhPYSJQyT2vffKncvG5HJFTVqtLOFNkTO5A+YknT4vjK4hN2Oe0xsDdZWPRfxy06q
	CgPa4CKrkkcvkvpHAgqRoU7gteY=
X-Received: by 2002:a17:907:96ab:b0:c49:b393:f1ab with SMTP id a640c23a62f3a-c55f3869a74mr301052866b.30.1797233241238;
        Sun, 13 Dec 2026 23:27:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601807377sm142505466b.78.2026.12.13.23.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:16 +0100
Message-ID: <20261214072718.2754386-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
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

Hi Jie,

On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> I have something similar, but completely clean room, not sure if
> disassembly is going to be a problem.

It is not a two-team clean room. I read the disassembly of wl.ko and
compared with register dumps of the running vendor driver. I did not
use vendor source code. If this is a problem for upstream, I want to
know it early, so maintainers please say so.

> Very big patch, recommend splitting it into:
>
> 1. pmb support
> 2. bcma support
> 3. small wifi driver.

Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
binding), and the driver as RFC with the DT nodes.

> - I have set of patches in
> https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869

I looked at them. We fix the same three things (revision >= 128, slave
port at 0, window translation), only the code is different. Mine also
resets the second master wrapper and pulses FGC for d11 rev 128-132,
the 802.11 core needs both here. Two bcma series for the same fix make
no sense. Do you plan to send yours to wireless-next soon? Then I can
rebase on yours and send only the wrapper and FGC parts on top.
Otherwise I send mine and Cc you. Which way do you prefer?

For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
so I keep the mainline one unless the pmdomain people want something
else.

> Naming wise, it doesn't use brcmutil and the structure looks very
> b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> change the name to b67 like b43?

Fine with me, I have no strong opinion. I keep brcmax for v2 and
rename/move it when Arend or Johannes say where it should go.

Thanks,
Wadim
