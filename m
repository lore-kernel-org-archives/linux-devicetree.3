Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926324;
	b=G9Wikcmc0XtQzFWEnxJe6Zid3e/FJHH5RKeQyVBeZiIr1/i7lC+xtNAL5v450lchAwzq
	 fvi1xdsoEsijX0qjF8ZCbtmv2uTfSeS9m7lgf1akD3HRewoZDBIBlUD7qbN0jMEKoks9B
	 BILFOr3IUWnORrFba6GCTwXd8ozZfEB90QUk8rljR9UEdP16AqfLdKGt3CnS/usXLWbrG
	 g2XfzrNq8fmE2BrlmmcbbRUZTuFn508ZMh2NFoVfTQkL3HzDKOHDoZCKlKx4CiQUOorQI
	 74DO7SY2Uecj3QlJzsMrbeQp7b7tk82EnMpcCvEIGJWfCcUhO+u1BhElfHKWTg+IKdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=HL/Ho2WvkH8878C7zYJe7cgA+ZwaVVFgixsXi0RcjtI0T2UvEWPaUXTQWJTA1Jr5KKaU
	 12Mt9r81M/ZiU6lmmslUflaMwDmuMuqE1fD6z0shyImYZJw1O3ts+5xtVzcmL8+a+hR+p
	 htnFN3F1YpIl6KPi6QECx4Ds7KLAvGckWEjKDnvDMIumZfvwtOaU7M2NwT0Y8T51QyE05
	 mxo68SiSNwEoDBZ+UjWM4irzgBuljUtJdQP99FkRVWooHbIjFGo/CJoPsBWdmMSsCkUGb
	 aqbl79egrdAVO2pzX/pNayXHiE4QeV+lcUdgmiAFARkH2eQ+e+X9i5An3w2raawc+Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L976UbAn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pluKpo8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CDD606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CDD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L976UbAn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pluKpo8F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926315;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=L976UbAnFwfviCtmGwcefYS4jCalAdgUVMkqZFMXkosxYS+618gU6Px8eOUI7AYNIGSo4t
	tZ7E/NR1uzxF6oGXNjawjZ3Cb8cRCpOFZCKnlTEH1znMeS1lZBfYXWsPL40WdpUaVN9LVn
	fn+LqQjdOTVUbAdnWvTU2jAj5hRzFZ4=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-342-m2sHbI-gO7CMqDXDJqMg-Q-1; Thu, 10 Dec 2026 18:11:54 +0000
X-MC-Unique: m2sHbI-gO7CMqDXDJqMg-Q-1
X-Mimecast-MFC-AGG-ID: m2sHbI-gO7CMqDXDJqMg-Q_1796926313
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5be496d4677so216750e87.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796926312; cv=none;
        d=google.com; s=arc-20260327;
        b=gnYVvTU1dcsnXZOCAn/VI1i2zqzavkqaDcdO8obV4cDufd9Vw1ydaR1BqCCiyPRZVV
         +2leJ4giAsBeYdhQVpbeec8M+010Qz22m0Y5GIF0lyUNUbJd+D6Rsbgxal8d/Vl8ZJ3f
         1RlnwnlEulynrk+k64U19vD8aeqfH8jGHAiNvDSUXYQBc3scq04gWuLlm/aaOjFYN3Jo
         SZ+P9kAh/TIYnSLOXDcpph+Y4fPSCalXW5sddWsZp/cQdyRmQ7f9Z6oGHCEN2exGk3QV
         AoNhlhIukUjZseBF0L9zPKryfbFPTw5lUT/vwXUCl9CWEmiOzP/RqB9cMRYgKtB9jApy
         3wkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        fh=iKWEDhXYhuw3K1VepKe9aDzZNyc+kkv0UslfynPNy7Q=;
        b=CzQioRYXfch5/BL5yldMY50MrMeV8xvMCbuT6ywazz+PEksoV+v6tv655Pry/08BG/
         napVhieq9VP3lPJR9VVQA9BirbgSP1uD/v0KBaCp2geb6SLYwwvYRT/l9c6NwlU3sWUX
         O8FpZZ1mTfa2HrJYo7V2mmUUbuZVJbHgFd8wdN3OH6Zp66fQoDgA30N0nS0X1uEeREPk
         BEd1/TdzQpM65rs6r9n7C9UpJBxVBgp2PHeJFm8c5DnjYRKT0UgoAiDkSGn87z9uDel7
         0sQMEYfPlJzYZGTnH2Ujjw34ySDIB+nFxCLmbsHenOwNl22KWq6Wdl9nE0mx+CK3dYNm
         Yd6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796926312; x=1797531112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        b=pluKpo8F4N0u0uJPDZM2dmUP92o8iIXtKrNy4jiERVzDFAC9//1Pss4GkewEh4lFXc
         TyRDszMCluL2oV2hRkpAnhomWhTgI7l7ZHp7+sJg8/Q0cv2SdGV4kbUDuTQDLWmFMPe7
         30Eycfgfp9g+f4KHnwNNcHmURxzjwlHl4nPeLRX6yvrGzhoJvqqxGNkh6M610fRCa8KM
         iO0vBt/JmA7LREqERX/0HJjP71I4EgGByjEXzGTVC8njHwiqr6jT9P8AmU7ldwpWqRhV
         6Z4za/7kYqmwWS07PDdewzZTN/CIxriZw9gKAGcWNSXGchU54GDVyLhU74nHUQ7y+cxZ
         04iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926312; x=1797531112;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        b=GzPoldWmLEl6XF1OpMKO7ysFMRXfXic094ofuRS/aCtIIxNkfYbAVNrcoSOQXWLKP5
         iOQJ5w1ZpYQ5Qnxtinp6MPdJJVouzJNwVGY5QBeH6kdz8BNCbRcgME4goPUHiRHRs0+1
         OhNDX8HQA0K0zJIfDbt6zOu3Ui18g+iHDP29MeprhuPo6p+Uct72l+MIPFB/VtkxE9W2
         JsyH1GRF2M/cN7QqRuukDv7/DuCWtiR9yWUcuKv1cBpC2a0n5Vq86JEmsICSOV7rZ+Ps
         GT5Y8b9aOacvuF9fU3W+EueR+9a+xOdInZP2hZEcAbWu6tHgNdPSlFCQJc424+Hfdp96
         mW8g==
X-Forwarded-Encrypted: i=1; AL+hErG0FrReEXa4l3Uqb+H2PFxH85MSwW8cvBVsr6kFqczvNWiEr0UcgDiriwup5ULoN0bIvGRbc21edzsr@vger.kernel.org
X-Gm-Message-State: AB4q+uFIitvEc6hxMt0IuVZXdN8xsBUp+YsR0fwqaIKWRg/zYZeM99Rv
	qan0NXnGd0f6t/DqeU0A/5BuZgh/gqNMCDjQbQbhl1tU9vJcArKYZlsKDEqnQsPB/cURDgxRIxA
	kjaXc/f9J76Yc3I9xkmjqfEH1c892+zw+X9D338iUDyaiVxlynK9xJCdm3GAfGetJw3zpDO68em
	u0SpqO6QmHcBoKh6VBOpP5ypswuTZ9u5BCHxmKJA==
X-Gm-Gg: AZFdTZdEUpb3EDq+YXeHfA7gCWVM4dZh15c59VJ8VO3gftbu8cqOFfiOG96ySIvU5l2
	1O3dkFrM1bzH/M20SYjniNbf2p6qq9ixu/tZ29y/YpRapZ7PbZiqU9chkNm16/Pbl0OYxYqacrD
	pC5DPKf6tW8lm3SrvDewWcySKLEnsRrlwJAy2lyE1IjDweRxf0Rbxv/yPb
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id 2adb3069b0e04-5c50552e3fcmr17053e87.5.1796926312590;
        Thu, 10 Dec 2026 10:11:52 -0800 (PST)
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id
 2adb3069b0e04-5c50552e3fcmr17034e87.5.1796926312129; Thu, 10 Dec 2026
 10:11:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:11:40 +0100
X-Gm-Features: Aa3M54rN2BXhGR04Nz2ROvc7xUk2kHLsBgilfq2rSI-u8v4JgHSpzRQpjiFStgc
Message-ID: <CALE0LRsmR+dk2W4zh+ry-c-Mp7_dU=JyOButpUsRNrhBW6Uu-A@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] arm64: dts: s32n79: route the NETC IEP18 MSIs to
 the MRU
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

Thank you for the patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> On S32N79, a hardware erratum prevents the MSI writes of the NETC
> endpoints from being translated by the GIC ITS, so their interrupts never
> fire.
>
> Replace the msi-map of the NETC IEP18 bus, which points to the ITS, with
> an msi-parent that points to the MRU MSI controller. The MRU does not use
> the requester ID, so no RID translation is needed. msi-parent also lets
> fw_devlink order the probe of the host bridge after the MRU, which it
> does not do for msi-map. The iommu-map is kept, because the MRU driver
> maps the mailbox pages through the SMMU.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. I locally
enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 7d36c19d1f0e..d7f869d4cc17 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -234,7 +234,7 @@ netc_iep18: pcie@241200000 {
>                         device_type =3D "pci";
>                         bus-range =3D <0x0 0x0>;
>                         iommu-map =3D <0x0 &smmu 0xc0000 0x100>;
> -                       msi-map =3D <0x0 &its 0xc0000 0x100>;
> +                       msi-parent =3D <&mru_msi>;
>                         dma-coherent;
>                         status =3D "disabled";
>
>
> --
> 2.43.0
>
>
