Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925907;
	b=HA7WpOJkQzdmCbkcXSsGyUiHMjn3xOA9Zx3ZO+BZ7z1VnplpERJgV9UR87kD/EaWvzLo
	 55xWl8pt8MnhIUPs9uIJ5usbdH+OYJoOzNLXLF4KpEnUrE/95ETY25TwSRH5DGoClcWaN
	 Tg0AshBRtZhgie6hVrLsJMKcBYd518Qz0il0pBfWW6D6yvhcpQVXfBldBZMKtGKDtm3Yb
	 czVg9nCfICUfOFF+fOFuMMccXskSnwq7EeBn33Fjw80LKQNWO+xebFyS7pLa+MSQ5BbWT
	 6swsFHuy5cVNddgabLNmPG/hSexrD5Z2AZ7HbA9z+xocsnykyGA4vn0vPzQOu3gbo1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=tDI8423lu2v2AAUMH8dVQwTQyXSKeMeBPRPmyJuD45zulB97kVAXkomMaFkxUtlMtGUa
	 SuMq30odYoeKsHUfOos1kBreqwtqZk2cS8TEs68ufPmnO4DirnT5vpoMCa/mY5Vm35lOn
	 NsqRos6rhQAANX/Qr3lGnaKyRQ35tKVaZJyvjfURbKm7C//BDHeIg7NDsf1ShJl5nWY9a
	 5KI6Lz+4JFWFmpwjyDK8mF1ZjGOKYmM+eXua0nDgeeRxfKcPIuzOh5eVSDN2CWy0PGxUk
	 IFMLgUR/Iq9tCCcNW9/XYP94DZmsWu9zEaX3Sp/vhpdRVQDp4oWXiPm96yodOYk0ang==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ALqxsEGb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sZMW611y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9F9606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9F9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ALqxsEGb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sZMW611y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796925905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=ALqxsEGbyuvME36p1ZrgxATey1hruH42WTMn356pERjk/HXAujyq+fNy/v5CncEF78bLNd
	d8oZ9hKa6nkSV9caccc76vvsR9rB8CL5gg1tTdLLYSHX+rAANvRxAUJk9G8kZPB5PE+Won
	9PKWTuN0bpjbcNR+hKWEjfqxkCuaPS0=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-27-gGjmwMKdNjOFo92gVBcnAw-1; Thu, 10 Dec 2026 18:05:03 +0000
X-MC-Unique: gGjmwMKdNjOFo92gVBcnAw-1
X-Mimecast-MFC-AGG-ID: gGjmwMKdNjOFo92gVBcnAw_1796925901
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c16f4142a3so99671e87.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:05:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925901; cv=none;
        d=google.com; s=arc-20260327;
        b=OtAKwyEhSQzgt9oXs/keUUbVt4uw+J14lynkozn1yMGQvnWlyku2mK8PAiVyWAmQBw
         YS90SHQOZR3upk7ori+IdF6NjmUMlAo48CHgQ9a7xmRUpD/H4qymTxgqC20OOptPWBUa
         ETgLWYY4swHcUgKQxEHMYOp3OVwCmguHl6udEVLiJ4RT25QxHFRFI/VgFdM5vPxTzS+/
         kpu/S3JNapHXaR3m2OySSFd5Dy3jVsdXjSeZuPmmAERIWt95XOCR8fXgxXZSJbSED4B5
         8nGNT8qLzGXc9c6wMKrZ/bgWzqEQw3JUcJWTPrrQXRwG6xn/iybkl8cseIzS5aNFA0Dc
         LLMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        fh=K3i3oIymp2bOJqxhS7/Ei/02kN2n9P0/AkSWt9cpN5s=;
        b=L3IOlttn36iexgFjs+5pMePhvOecw0q+qHklP8Z4ypHTnEBvNfWzrpZHHTsY49sHdR
         0J9t4cuabyLN92KPDUqVyoQJwN5iGmSWx/c9Ct/2CCZxKYRE3GxH5rSbMzTUTes4n42y
         Uer0KO9zMCdSm3q685PSn+6wrj/Gh0vpeRfDJCMinrUch532sXT0GVg9PpRYfr+38N+v
         gFxB8x+CVFza0f4k+BJ4Q4KX4oC3DKFhJQ2m3j7LJVBoA5/gq49e0auBWJuPui4KNmYO
         m5TVM63qdB+wkW8jinBUnD71iq4VStOYfNKTHziw+PhN8iG+vNjqg2UsWddscQ0pUrxN
         n4Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796925901; x=1797530701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        b=sZMW611ybcQGV74mjBsMKPm1XscPtuJxw6l0tPjPG/KxBNZPXbkydYSNsq/rF+SWun
         V266ktExUcJyyag0aSGPmTa8Vpe5xjHltuNFOjHveOaQa+D2yV6jdwN31JLrTlaL/xZl
         xpoMltygpaAOnyYhHBiZOjaZo8MYLqdLF1GGi111vpNebeQ+U65WJtjSj3wQ4XBACOVi
         hBQNwx4Wn3XCHjnMvACBzwZWCk7nvBQDMwcE58UX6+8UkQAftRr2wKdxNcgPmy3tu1/i
         NLIyYiE1bw/3SKCaJ1b+agh2uG2W46V60pQD3x3lP8yxnFPhLLb/mvCTq8cR5Z8RUfXE
         P00A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925901; x=1797530701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        b=157/MpoOhYZE80NVSFm41juk7wqvj/cJQTq6AZLI4dpeG5Ba/l66xrpqy8W00TKRUT
         WGatZ0EyO6J08Kobxsj34v7WfUd7jy8SAWgtQKzd3ksKl0fzw7Od+fklkA842+8Zl340
         oAmMLB7vl5vt3YM98fDIBPfKaJt4OIolriOo5pyB0LP+nONaXCmtG/+6L8fA/SpH9f7j
         BZGBmU1kXEzgL7d9iCyRHivGoYgqn1HixHbxRTVyjJnK2d7KYms7YgJrQnIcJMWQ9AF6
         S0cXhh78MJP8jkj9167gxpnefD5Oa38myWKxrV7YobKk3i6aa5OYA6LNvarY8cXa1xHV
         sdKA==
X-Forwarded-Encrypted: i=1; AL+hErG3cPMTZI9UWQnDyJZFkss/lzk/Vw9GkclaBdBPGEfGauwrhP4tEQXOZQDXHfmKOYmeAS2UKL2J2HIs@vger.kernel.org
X-Gm-Message-State: AB4q+uGLqLMIkkRUgUR6swohdfbfEcXsT85HiyYwSDvx9Zmb3qrW1mED
	Q0t1VYCnF9c6loErx/4J30u1o74HVpN8hQ3mmpLCeibL7xuxLoNI1sUQKr3nM3BY0dmuwmfSV+G
	URU7U5csQE+seo3Y5D/ondEqrEqqm8AdkJ1MSSVS3xHyhoE96oehoOnKjO/u+qdO3kv6ZAuguAz
	Z0TmHhU6+Eni20NPzBHAhHW8rLZUqulJYcenRrdA==
X-Gm-Gg: AZFdTZdl/pyvyXd7nhhEOp1EVgFIZ9Lch4H30414W7YsWJgXs1RT6iCnYmuMiKsuTJw
	OfkiBVxzzk0m8mjG323hdWw4fS0vW1XtsdmgyAFwketCFSGUrRXV8Gq6LlsJR0tYUzyWf85WOlE
	026/vCyUI1vvKg4dGZaXB/Qi0fzQLyp0tsNRoD8K5gROC3/Z2DXws4hDTT
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c5054afc50mr19313e87.2.1796925901171;
        Thu, 10 Dec 2026 10:05:01 -0800 (PST)
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5054afc50mr19294e87.2.1796925900699; Thu, 10 Dec 2026
 10:05:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:04:48 +0100
X-Gm-Features: Aa3M54onM4J-Ch9XfvE2RH88sQZuXI_iQE2ss_qn6Icj38s--vjUGfimGYMzl9w
Message-ID: <CALE0LRsPj=NBapLaDqcX=Uwv8f8zYgGSz+XZy14WFczz9PtHpw@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI controller
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> Enable the MRU MSI controller and its eight MRU instances on the
> S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Tested on S32N79-RDB. I locally enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++=
++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/bo=
ot/dts/freescale/s32n79-rdb.dts
> index 897ba24ac03a..1a679079c0ed 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> +++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> @@ -47,6 +47,42 @@ &irqsteer_coss {
>         status =3D "okay";
>  };
>
> +&mru_msi {
> +       status =3D "okay";
> +
> +       mailbox@0 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@40000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@80000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@c0000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1000000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1040000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1080000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@10c0000 {
> +               status =3D "okay";
> +       };
> +};
> +
>  &uart0 {
>         status =3D "okay";
>  };
>
> --
> 2.43.0
>
>
