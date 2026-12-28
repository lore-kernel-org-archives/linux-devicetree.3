Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486283;
	b=e23hTkoGitwUb9RdOXNot3mBXhArqDN7K7mKgzBnqnGjD3JwdJtvGwYg76SB8A7lDuB7
	 R3xWG3lOhWgnU+VuWU5RDFZH1KiDn30TW+jM43jm9ZaHf/9vnrq2kJDISrGDAA1lc+q1t
	 kbJIVMtIFMS/Aqh9STXJLHi8/nj3SDqAPO9fvjLVsXIg0ABM8KkzrEL342XEOm31jXkNr
	 mqWIgCjOapnf71XkYvVpGHv369wM/5ax7bEuxhDt39mQLqBmP2KJes6tP74SrVg/AaDZ3
	 FUdS+aeLvRuyveqO6SQykSNwCdjduGzTObTRn0P38E47y76TefWkqPkA51q+BINLwbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
	b=ZKcjZSENvIB2jGT6jH+7+EwR77WiDuyBGF/RW6fV/6GrI7FgfN4as1cabHCTIAc5XJpK
	 APxI/ogquka+4Tk8RmCAr3VxCiIwDn7gVTo/HJXoz89T1mQ/wr+EeYIRdtc2BLXb1TMv/
	 w74LtZ4c3YZwn8yHLIqLEZ/Nr7zM2xZnqeJvXkCUHzQlYyqokJbCJyN1pB7Pg4FmjpML9
	 r1cyTOEE0FQNUEe1NIsP8eLAY92MH0CUhDT5GY0MJsklKUjUTyf8ZxSG7uhjwxEjrhD87
	 ZRCjSzYKyKP9tyNKD61nI93osgyt+Lv9Nv64hauVgJF10BCBvFAD+tlsPh+3vzmClPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dKXa3k7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7620D606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7620D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dKXa3k7G
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b92a98d179so29431077b3.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486281; cv=none;
        d=google.com; s=arc-20260327;
        b=R/PO0hNmGh6F2dVZ9UGPnMPiq+OtQw0yCa+SzmylIbikRTaL0Iv4eoOUgiSLFOHS+1
         PMX/8MiRg2x4xaCjb8f0EQ0XWOflN4JKt8ytnjeVvnTdOt4oD22cvvQJ+S7GGPNg++bi
         1fCXGsAylrA+BdcW/Mp7wCk6KQ5v7x7LrKaO4G5+MMfHLtr0jflNKXNjm45W20kJJhLz
         q+aqqBxBq7wsJ+z0Hbq+RBvfBgNyBUfME386aN8Kn2RtOAWH1FUgkh5v18p+w/NE5vSV
         TFIa0Z1n0OZoZ7A+TbzvYX565X7WWoCdLmTkjuz0TQUR/Ff1dvh1Cz/gFfFjfHfWpmmX
         6GuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        fh=mgBrTZKIbuDl33/zMTR+bAlvbfstkEbVKyZqPgjwnN0=;
        b=Ku+6dtkJIlCQvTSZcwnQ+mH2vkEOSNftLninIwqUXHdN84CJzWhmMbwtcx9fKuspHb
         AWUbcjxe3kH1F3fe6tc8Lyy9Kb1v7aUay3Xfu5O4Rls6jAvEWwS0ehpns29A61M7jJNO
         XNm+oQhQiReTZFFtj6ZM1rk2LcAd6whl7l3O1vHaqcAo2JvI6aYfb141V4Z91ZbzgFl1
         u4th+5Gzev8TJ+mjwJQCKgPMC3lp8UF9dkswBNeZ/SDLStEX4Tu9i7Jd9rSdEA5+PYLg
         yiu1sAU7HcBFZ3Tflr/B9/JbXZTlrXSL5T4qA22t6smGKwYOEF49mwsqCI2S/lzOkVcZ
         MH+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486281; x=1799091081; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=dKXa3k7GBcKJ5FDayrVaaL3D8NrbF0diuWHT4CqFiKz3k0DXR6JZ+MZ7VhuJDgpYqI
         V+ucbL+JAkVrM9UZjeeI/vOKOa5bF5UMXSBtTEa9hCFyGvLzIBqEyBzjzOeCv7cWYyQC
         RS9aVIQRKhBzVUD/SMjLwyV7k6Hc2z+RCY0u+67jdp+W19tD357y2UfdGAKVYB/czY4q
         jawdVDx4NsZxfhTZgSrziIBtepFavSrRmj3MF7XLP1Jzb0gPzH2p4w0hW7RrIdoZDvdv
         CVJkVXhXUvBwTyyRioXtJ24ophotj5iKtvdrXX+w5w2cdS6eWbx898AHSnce6GwpxPuZ
         wV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486281; x=1799091081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=DBrg7kRgBbs5wOgNfGbhdBoaCDG6gTLOw+U5FdgSqXVRv2GWikbnVYrekZxtG2WECf
         Xryu3S1RIkjctXq/C4NGazvexCZRcUQxfANzSw8mQ84SKesXleRG5sc4PNrSmkLAra+c
         GazDShQLoItZahnTzxtaz6b88p49vxpDT+oep+pDw1mC06p+QcftGvSwcju0+XIhTjqI
         vFbtiZYVo4lwEFIsZBK+ggcqAWc2wasHRs9gspkU46IELOP4nSoj/ZlZedejte12jCsE
         ESaEWpx+malL8Q4i+VzGupD6iz4MnzBnEsOcmfLYLnqRfT7QVyNhIePKgnIYY5yfLXgw
         rlrg==
X-Forwarded-Encrypted: i=1; AL+hErFF06nWIAo/Yn9RuORFGrzIor6roeE58sCft7fwOLp3PbASAOW3IhhCIbV2kiikNs7cCNM5oGPRp/f5@vger.kernel.org
X-Gm-Message-State: AB4q+uGo+TRYdAxjzaYH21c5K8HOnKC3TZ8rj/YfOTF3abLWtQkYvVNJ
	8KgYFNYSaVk+X8IDURqjI5DXj44fbUiMzJqb/JJotnEQrix4cZ5nN1rJHNOyp3KRnXLjksaQiEp
	ypALZEuj6UftYk+9NDI7Op2Siil6qO3qNIayXqpkOLg==
X-Gm-Gg: AZFdTZfAOxYvxboNQTY3fHgivReiYJEiDRGpcmsS4oDDK1s/iuJHLqo+RJr9nA0m3mR
	sxX5Eg0HO3Z1/vy4XFECpqGHhPy/UTJXrdHLfq9XtxcTFJlGipxFWdqZzA7nSb+QbE3wGPHT7tq
	TpIj/DFirdUZpiM7BkCMwWyzVkc3EmiZwhaxKj16TyoLxDNiJ9N9ktdNLNzMUR88mOYwHso4CfE
	FmDH6Z4fMTSQNmrZ+it9Ambz7phCo0yJH17UKVRVz4rDwK/flYtzRFTBph+ygq0tGJdTuCjiL+T
	r0coa4x+yVV1C3eAK06nT59arWrHCS0BriUXjdtoYyWQ7Awt1prgA1NMcxI4imkGM5pvQt+/G/X
	JGI7dJ/ddxnwgOWJamUbX70wZy+/++ML7lXrnyghNt5w0EvOL7cJN5qs8B1UVnCoRH6hI0JmF5S
	D0vKYRTTm5el4eQ9g=
X-Received: by 2002:a05:690c:7108:b0:8b9:4c25:4ebd with SMTP id
 00721157ae682-8b94c255108mr22776627b3.20.1798486281266; Mon, 28 Dec 2026
 11:31:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:30:44 -0400
X-Gm-Features: Aa3M54oNv7HKafsVPKXrIbUIzG5mN3-xk4-Ny4D6d5E8O8yXUOxtsf8pVD3pjfU
Message-ID: <CAPGwodp8xgVNJ4CpCMYE2eVLLXzshSpb1Sww_3-qs3r77wEvXw@mail.gmail.com>
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
> of the NPU power domain.
>
> npu-supply is set because the binding requires it; no driver uses it
> yet.

If you submit a v20 for other reasons: This would be clearer if you
were to state that its use is for future voltage scaling
functionality. Otherwise it raises the question of "is the binding
wrong then?".

In any case:

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
