Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796074966;
	b=2oJn7KgzX8DqDDfKgj9dqjW4lkLXrN89h8fLDz1R8odNt2jtOwqm0sZBz/mTjGzvzcpD
	 hCtnuRO6QR1EtvmPSezUFIP0TRjYCP3FDo9rawlmPq7Hg/l3WcumwtvZNGkD3EzBTM/DB
	 /Hg15ZgiHQFX6NoxhfjbE463VqdxcWdRzz8s+7tjgLhbwx/kROsnu5G+xysTlToA7VDU9
	 mZ9BVpSJDx14KcOfc7A6Hl1hSf1uE/J0OBmNRILLH6QYoVO2WcaohLmFwmBY//WUSupeH
	 MD7pUOL6k2G/Abc6B2Lywf3BXp1KFCtkAuTg/a52mA1usBTsx8Ksg7NkAfVntBTTcaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
	b=Xk9oh0YzS6EF1tBiXmsyyvayPJKmif4gk4c/b/0qHOyj6ablGqnLnHVtl6uPlrQk4Klr
	 dRy7U53yb1WbylkTcxWrgU+StKvMzMGACkyOoNCvcuwoWSrijcyEW+LRQfbA04SjXvZSz
	 WHMybOnONa83w3+W6EpGqnFL/DMgzrNfJWYGKsZHJw+zXwUlh3bIqEsuRXm4LpMq93VHg
	 Ujwcq4Kq7Z1cqoCIKLUn/Zy1ozs/ycNuMfw6iWZIbpwccbglD2yEAn2KLqQCdF19gK6sb
	 5fTRhAC53A3LkRCGpHmmR+UpvDX75r6JBGinQkGHlFO4KmTyxmW4iDjiRntBuZr4zGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRGFGeIX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30B2606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRGFGeIX
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so14201928a12.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:42:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796074964; cv=none;
        d=google.com; s=arc-20260327;
        b=MszQcxp/zagqpB+YrPLFssKE1ZQ469Be9UDBOdkGUXLvZxBSevMww+7edxlIT/oX7H
         5wpGl4cghft2vz/L39i7TLYXtxmmRAjE6uEwx1/vv0wKmcon1JPIgI/VNQyRR92gahuR
         nCjpK4kPydizoLnLkH7tKfRTLe4A49MYiqWUvsdi1ZeTSoBeSQQdgG5gPkkCxQ8biyS3
         6760YCsc0flz8GqZXuMkrm1NItiE+u1kTuPb1UsWkUNc2q2j6DAs9T7DfpUKyroNzJsr
         UgKXLE8MIE5rmhpNEyv0kJ+wq3lZs98tIHaIWZ06n3CrCw4yFFNTM8eAEUJZnAQyHdnx
         70eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
        fh=ec2UzDnpvmZn36z+co0m8NayiASmxAK1JFklvOJgj0M=;
        b=dwM5R3OuhifYoW5k0OrTcs2cHGA9rosAZ4Hl2q7Uja4eUUhCpgWAvufLw9IEla9js1
         I/2VgNmpoYx3xffEu0/AyUfxzTQrGZkIyLa8Q9PMbaaduTEWcNHMmUM+jO/iaZUODCh8
         E9Sv0D1RkekVXbkHI5t1DavnSw+7XdFqo/uibTPtHQ12N5m2Xj6N40wNcjG4de1FXfhg
         v+kL1gORPoGYDYDJoTX2BU+Yv+vhUtvAj7NaiqZHaqenV77k585fLjq/piKNrxL1OoEf
         vIXREX1/8sFE1aTH+7Zbz2GdvgcpLhCYqVZKYMVXgD7vnFFdSQ/f3ltH67jNLUfnU6bi
         TXmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796074964; x=1796679764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
        b=lRGFGeIXK1pQRZHektPVYFMcLnRng3TqWvG13irilHqWhdWX0Q68xv7ZhQdNxgpLLz
         OOfgdgNcHNmTElkc4NVmuDP77hC1jRX9LSMJoo52WXVF1xvjsVurve09XnipccmXDgV6
         JNPHaH1uiJRAVu3MffxpjvHDKjBMhuOMR4R0Z/hzC47Q/9/HOokCUFinnwB66LXTrGs2
         Ah12Fkd9j/yZR2n976stj33z4mK3TpWJXqmsTlvSmqM2TtXm6OW5oh2uga+9atUhFdpd
         G+nSaYjy0+tgGAgFXUUdwdPzjQemuV1Ht5pG41eYVBzdDxVL7vf/NxtfClYYYUsy2yhu
         CX3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074964; x=1796679764;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWrVUln98ZaOyD0kstEHORLMppFmCRkIatlQw+d345Q=;
        b=1szu2hUuNUamCsLdIfKMDP7YlqWF6tezUIqZj+lUvyK5nkhXB6EgQXwTU/d3SiXpqB
         Fc3DLh3WC/y89m4i2HEvpm0mo2mHY8RY7vaV9v3RAL7yRPrb8V9WH79ncs84JcsD5WjJ
         GNhypp8dqXeERLLhPZm+RLnB3ncD7Lp7Nk4OWYCIJXdB4I1LfC2CsyG+l4pw5TlWoQ5s
         Rzgxs2pHFkaVpIs5DH6rUtgsj+Twk/hGnKnTe95sVhVYfsKXpPSD7qUxVwXxH82adXKT
         tdgpZtEB4LI6NSUpw2J0596eh4W3qJMk1xPNrqHrrvlcPd2WvK/LFh7kWGmXHFfu06wN
         oy3Q==
X-Forwarded-Encrypted: i=1; AL+hErGw1uXQiB6EPd+fO3ezyu6GeGO+XdvSwSReFSpi5vnSHbixSDI5Ha5M3Muq96JRWhUTkGLFNeVqRGqN@vger.kernel.org
X-Gm-Message-State: APuU4Z9rgdEvJWXxk7RH8+BTWtq3XmbrG9n/E2tMMQBTBIlOh61s8MvW
	zV69pcDJbPmytNmStNvwKsdC3XCmn/JIaaPXRahc10bLpeBdYxzs9vqKb6Nz/XhV+jjTGj7Kr+c
	cVxUKakvcDGhKjGFnSl2atn0Bb5Wen3g=
X-Gm-Gg: AZFdTZez9826GWmFTNNIzIRGitAd6FpCahxLQ1YsPcj4MtdSwYx/1M0amhjFsmKcmSK
	4HM0c2jc4p3al++EpiKcNCaM/QrioYAvKXaXU7apJJHyD5LkjSN+zA8n3QjVH1lzLCiuspr59ud
	cM5JhDWNJqWpR/G8Dj8tOeuFGkI9CFpaE0DgbUftQYtwMZ7p0I/lU1Nh55rPcBStw4PcG5ZGFBc
	p2cALUSakNxp/w/0kpO0/9WxqI9eW11sNBgwe9ZjglgN7KkCwSnvK3VzguenhjuAS60ERvcF448
	CJNFSgtrfpKDOnnBYXNPA6h1ERH42xcrkM+lmaSMUnaNZOlj1Pmh7gL9O65gqpyENqqzdCFLA6R
	62xuujKsQHezdWdEAoBZm8kokvVVEFaNuli7Hje82W+csC4uwJt006NWLMNJ59nhfde9Vl67AxS
	yPbuZkfSNQaaahcVPvSY9KSLK+eJfK5nq0VeYqjEpCn8XEFL2A7ZN/Wa3j3JqJ0nNqXgxqCqp3P
	w+QcWn1RVCkZJ9JNzdLIN7VxALMXfmadsM9Do79EMG2PTSzjIhmno8Mbt4emxwl+U4ft8Y=
X-Received: by 2002:a05:6402:94a:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6ba37c7c39amr18425157a12.2.1796074964108; Mon, 30 Nov 2026
 13:42:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <3ecb745f-1d81-4f8d-90bb-2af00c8a99ce@broadcom.com>
In-Reply-To: <3ecb745f-1d81-4f8d-90bb-2af00c8a99ce@broadcom.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Mon, 30 Nov 2026 13:42:32 -0800
X-Gm-Features: Aa3M54qlUpFsmdGsPxD2EWPzgtWXgb-_2liFYr3sAD7ZDPfMhhkRQL6OxZaQDHg
Message-ID: <CAKxU2N9HOiGmMCXwrr3JK-QrQ+ZtKHni0ySqsS8wDSgA9Jxs0A@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Hauke Mehrtens <hauke@hauke-m.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:49=E2=80=AFAM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> On 11/20/26 16:25, Rosen Penev wrote:
> > This series describes the switch on fourteen more BCM5301X boards, make=
s
> > switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
> > MAC address can be assigned to gmac2, and disables the GMACs that a
> > board does not use.
> >
> > Patches 1-8 describe the switch ports on the RT-AC56U, RT-AC68U, RT-N18=
U,
> > R7000, EA6300 and Phicomm K3. They also set the WAN MAC address from
> > nvram, so userspace doesn't have to. The EA6300 and K3 get an nvram nod=
e
> > for that. The port mappings come from OpenWrt.
> >
> > Patches 9-19 do the same for the R6300 v2, EA6500 v2, R8500, WZR-900DHP=
,
> > WZR-1750DHP, WXR-1900DHP, Archer C5 v2 and Archer C9 v1. The R6300 v2,
> > EA6500 v2 and R8500 get an nvram node and use port 8 (gmac2) with the
> > MAC address from et0macaddr (et2macaddr on the R8500). The Buffalo and
> > TP-Link boards have no MAC address described, so they use port 5
> > (gmac0), which gets et0macaddr through the SPROM fallback.
> >
> > Patch 20 is a fix: on the DIR-885L the nvram MAC address has been on
> > gmac0 since port 8 became its only CPU port. It moves it to gmac2.
> >
> > Patch 21 moves the CPU port from port 5 (gmac0), or port 7 (gmac1) on
> > the RT-AC87U, to port 8 (gmac2) on the remaining single-CPU-port boards=
.
> > Port 8 is the switch's IMP port, and gmac2 is present on all Northstar
> > SoCs. The nvram MAC address moves to gmac2 as well, and the R6250 gets
> > an nvram node for it. Boards whose MAC address only comes from the SPRO=
M
> > fallback (et0macaddr for gmac0) stay on port 5, since gmac2 would read
> > et2macaddr instead.
> >
> > Patch 22 disables all GMACs in bcm-ns.dtsi and enables only the ones ea=
ch
> > board uses. Boards with a switch node enable the GMACs behind their CPU
> > ports. Boards without one keep gmac0-gmac2, because nothing configures
> > their switch and which GMAC carries traffic depends on the bootloader.
> > Boards with several CPU ports (RT-AC3100, RT-AC3200, RT-AC5300,
> > RT-AC88U, WXR-1750DHP) keep them all.
> >
> > Compile-tested only. Every patch builds, and dtbs_check output for all
> > BCM5301X boards is unchanged by the series.
> >
> > An AI coding assistant (Claude Code, Claude Opus 5.5) was used to revie=
w
> > the series, write patches 9-21 and parts of 22, check the board
> > descriptions against OpenWrt, and draft the commit messages and this
> > cover letter.
>
> Thanks, I applied those to my "next" branch which will get into
> linux-next, will monitor and submit that for v7.5 inclusion if all goes
> well.
Great. I found an nvram config for another device:
https://github.com/openwrt/openwrt/pull/26862

I'll submit as a followup once this hits linux-next.
>
> --
> Florian
