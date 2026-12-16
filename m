Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405986;
	b=GJPgQKysh6CLzSODhKUKKlzHSbXoBr6FHl8NgY6UVtc1I+cR+l+Jy2NfZqLYT9sk3shx
	 K44vYMyLIQZe56D5HKNgUdspE+QnPIZbTKpOVHe2sNbf8gWy3zlaFkRLXwDiE7K3p1M7t
	 53mmg90CB0GZ4M0sbsdg/Iv0ACFTwJTTpkxzGh5iwsdFIp1155i0gpKJZKxUB1+0qYdNW
	 Xj5N54apAD6EAhprs8aZP/ectFaO4ss6yzAbDU9S9NBMPd8BMr7NfbUKePLOGUtveEFAt
	 9QVPNoENFArCXi2YXmwOJPldEC9r/NRNtsBqSya8ZUFIEl2vPiC0mJgzNqoYZOMgXow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
	b=e60YQB62b8N0ugAb9LTohl9oKHkLI49/u8i8kS49+oVSRNqrCrlLizumrglyfapj6gw0
	 bL/Ts94AkBQLGAUNZDk3sUQzL35I1MTTMWCM5HV3o/jfY4Mc32vU25xUCnBMKXkV0fcuT
	 cLWFIfSuTdV7Y7RHfT5XNQYzhF9icmBLEvBXdqruR7erV4u827UVzP8B1HXo4xK+Lxv1f
	 9gUfTQb2dAUC19/hOhrJ8ouT7evXUly0ehxl2mIVybeVfy0wsvQp0OMUmYNcibHAYlYGS
	 /1M2NJNCuqtnQXSqBUbesT2y1sN71ppIeCxzd4LcC/kxRIE85GHYXNrB8bl1Tf9u5ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC87606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-721abbc688fso39661eaf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405985; cv=none;
        d=google.com; s=arc-20260327;
        b=jGyqEGohL/JKovMN3R+eoi+TN7VSKgbRLPEB3n3g7A8KcNJTL2HDC2kMjuuOzLYcp4
         5F6IqbhqKRDej6hoc3YThFzZOtUF5laR3mwCO9nFM27yaKLbssp6txIuuffXrHgWvzwa
         dfL4YjVADLEBS+myGQAj/mTCZvpND+DNuewTPsnZOpQ9bCDdmLrOMogJLt/qAj8wvyZk
         qwr1T2yLMks+B4lXj+qNIzt30oFyPfdPmRCm6dNsWD49Bh5DEJeQQLP9JKul8whucCXf
         wkZbiMaQfCk2HsZAMlCYIQs9bpK4NNDmThn+5wOEfeNyjwlUpsi+yfhoSTh5/XIG+yrW
         qbOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        fh=Yps2Zn8o17y42OroAf0no375jcviE3qFsWay387As2g=;
        b=QAAIUsokacvGq1slZVGe3xoPcX/5FVJNR4Me6ubxfWAAfkeTH9ho2JznAbZLhLxDGz
         /Lz629J3kBFtcUGqd4L6a7ZmsgwYFuZ/zyIWakNiTInfMjgmfQ/rmSyjLHD5qzzu1V3b
         TdFque+Q+7QLdn/r9xEcaxp++5DdO3MyYj+Xi2rmWoVV0Lh0cOQ2e2oRQgfz1vBdFa/i
         LzPo+VEHPyBAQUye5XNV4jHmiJKB1vg6CQSshKgcbLE68PuB0ejk8P9H27b7jTL2i0HS
         cDsxNo5YRi/bkesB/QUpMgO98RRuNdzw+AC8JBUe0g4FP2bFNR0NWSrPZVZezOeQnGg9
         hD2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405985; x=1798010785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=JLHWOFn6JpT6TuUZAFyXR5l8po76O0/n91eDddWFs32gsWPQEnrbUrJer+dFW2upgw
         dCIAGdgR+ikKHPpRAS9f3DslpfxY3WEWP1ZG5s9f4lWhZHq5ShFw0GHBJ7ko2OqNvc4Z
         ctvnaHJjxBERQ5p7zotVg+7PtcZn8VN6TVrUY8cM/q3Wpy8ljM3T9kLRm5Wp6KoZDRaw
         I/P+CCRD4xjm1h+unbEwkrJf2cdOZtdAF+xIxhlsVuRpo/ePJf6ADjMv4+4wutZ4HBym
         SQLHxZ/gH7AbtBWxHi0e+j5aXDxIp4zalU5rBiNNzuKO/X+QefL/EZRXpCNqX9l/9yqG
         xP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405985; x=1798010785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=BuXvnwB9qbvExH0+d+PybnOJB0YRFTxfHqdrOm+BtCXA0XhjNzG29W9AKE0nWr0G5H
         gPwTwCfMQT66BkDcdD3bfsqvb3B+v7jP/fjcFgeDzzc50WztM82FXPIQ73kmHXC/y+vD
         oVqo5w+BNtDqF9H1cw07+zVLgKsZf6TeKJMpx3WduGvZW+KF2qa+0gvbk5j2dTBeItTh
         6JUplrpz3n9kUSYpYygm2+8CvEYIQE9UQQNhELaes5Kc/8Az6UksN6Nj9QQTu8Wsp61H
         K7evZ2bmiiSbN6Kl62Q0cXOLY+TiGL13CyznQGZBBHVpGSLVeSDCshbtJQVFM0zo2ERZ
         YoIQ==
X-Forwarded-Encrypted: i=1; AL+hErEtOy8bKzs9XdWHPJUF8Fr0bkQA7Ik+boVcPqVQOLQyz8n/HsAPALrXYKsCYw1mc8vLbXDSUVhvmXZk@vger.kernel.org
X-Gm-Message-State: AB4q+uGhJIB69Evs3x9X8HvvDNtEAS6FRakpnj0Iwo9RmcTzHiCDV55Y
	J/M+VQnpdG78xuHXIv74vS4vWY7JwheAvh0KoyB+QkPiQF2N+ZBEzLWL9cRNLL1Ix926uWh9e2/
	igJtdBBiZMx/DQwJ3arWn0j4rqp2uASM=
X-Gm-Gg: AZFdTZdvXJplQ5X0+fD4xbi7nN1L+hxSNffEbxLi4atZ+KIhk1xTuiEikPkvi6N8qhT
	vjpT9WRGNEtU4suQjFHY3YwUnoFrFqoJ5UQEnWY1QZ6E/kN69ugMnCxcDhVceYZimRdwvIYxEbv
	eNIF2DbJZLsWHAgUP2DYn4U7N33F/Lki0zy5HbtRz4q+Uete0uyxP03Z7eQDJRfwmK/UffCi5zf
	KAtdkllzQh8wSxSS5JJjTD3bEKJm0WMYjFq4CH6w2hU55gdsBlWpJwDghXlgyXmaiwlXENb97wP
	DorGxYP1o344pblRKAjGKChZ6e8eLycsBb9NMDz4avABk/zwjtW1ObAx4oPHFKbT3zFsFS8ik2K
	pF4Zn2oBmcNM6JbOfPNvM8mkUFWwfi2VJZ8ACu9wV/e6kp5kQBCQCvNjOl/d730/q67egg+zKX4
	a3nOseDkMLVpKeq4IJ2jCsQWr17JPzvCAAW57JOyJELAbYUGo=
X-Received: by 2002:a05:6820:624:b0:716:d887:17c6 with SMTP id
 006d021491bc7-71fe49e348emr1237722eaf.10.1797405985413; Tue, 15 Dec 2026
 23:26:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
 <20261214072718.2754386-1-wafgo01@gmail.com>
In-Reply-To: <20261214072718.2754386-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:25:49 -0800
X-Gm-Features: Aa3M54pc4W8EoWKY5mDSy1pKeTuoE12sH01r_B4LXwVFs6D4fPM5_3fp5nBHMJI
Message-ID: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 23:27, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Jie,
>
> On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> > I have something similar, but completely clean room, not sure if
> > disassembly is going to be a problem.
>
> It is not a two-team clean room. I read the disassembly of wl.ko and
> compared with register dumps of the running vendor driver. I did not
> use vendor source code. If this is a problem for upstream, I want to
> know it early, so maintainers please say so.
>
> > Very big patch, recommend splitting it into:
> >
> > 1. pmb support
> > 2. bcma support
> > 3. small wifi driver.
>
> Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
> binding), and the driver as RFC with the DT nodes.
>
> > - I have set of patches in
> > https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
>
> I looked at them. We fix the same three things (revision >= 128, slave
> port at 0, window translation), only the code is different. Mine also
> resets the second master wrapper and pulses FGC for d11 rev 128-132,
> the 802.11 core needs both here. Two bcma series for the same fix make
> no sense. Do you plan to send yours to wireless-next soon? Then I can
> rebase on yours and send only the wrapper and FGC parts on top.
> Otherwise I send mine and Cc you. Which way do you prefer?
Doesn't make sense to have two people send it. You can add my
signed-off-by for the patches I put on openwrt.

> For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
> two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
> so I keep the mainline one unless the pmdomain people want something
> else.
>
> > Naming wise, it doesn't use brcmutil and the structure looks very
> > b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> > change the name to b67 like b43?
>
> Fine with me, I have no strong opinion. I keep brcmax for v2 and
> rename/move it when Arend or Johannes say where it should go.
>
> Thanks,
> Wadim
