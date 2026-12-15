Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339835;
	b=f2xdWS5/1GOEtR/8IYYDdfCJ995oD7P4REJ/PG6W0+JHVarFgtds6WgOBUv5kXIvVWjX
	 TttCTeikdW2+7fGBsCyvWLRCmpFp040egXQtIprLM5W/wq89e2gSLsofE2e+icsECPCta
	 3z3LxeKdhdpajCyt13tHiLeQ/9hzB00nsB4n46nzkN/5TZweRiH+z2VDq/eHBTm3/rsTP
	 PpIzFxPvaHsdd2PHt65w0ZNHiMULYIRBB4Vi+vBHZg642EIv10RFC3wvSSQLJaLtJXUBR
	 RWqd4en6hDMxHYcPBig1LSRHB3HMT5Yt7sB4ex5/0FhlRQ/8IWB188IdD1+jglco1zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
	b=R54oMUg0FZEEfD4Vd21qw2PJd6wozFxc74aWsHCdf1qge+ZIBlTAmMbemd9DYWIZXdUg
	 HbvewpRnfHg61tv5Ydp7zuMzq78OmS+DSYZg1D2ezxQ5IPVsCMtT6Hm1TJFlk7NQWFLMs
	 VZ0XhwH9prib/F2+BfkNMeNlwdBkcfsF2J+NYaaGj9t2sQPA9rheH+rwppjOZDRi4AdwX
	 M7fAO527Oxi/EjbiWGt6ggaIRknwP66JHzGcd1M975+uemV9m9AkTo9c2mLcNHrpUasgV
	 QZKiQTPINc3V1EoJudWa4GZHI5gWDX1c4bx/ms/1tyJUy+vikyXotf8MKl43uve39DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vaw+y/ld";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1E6606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1E6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaw+y/ld
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-716c0217635so665240eaf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:03:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339834; cv=none;
        d=google.com; s=arc-20260327;
        b=Sm05aViegDd7uV7rPN84b166KQJjrcja9Q2sM1QPSa1RyxldkLeBc7S6HjYLDZuxmH
         +2YcVGzu6L/dYPVaKP1h1xelyfLNKZ/p7ERdsIbkxzkReCBOhRhIisoRQZCtgmhOpGEr
         SKv8DrE1Sq9TA3qUOu3BdU2Aj8hZYBASKMOJ1Cu5hc9HZ9skhdOnjtpH1YkUSgsREuUc
         NBC7PfFNOKyMEBY8zt8pk+sH0fZvsQh9z22xK/pycjU2dBVLaaTtzV242+Sfw/GbkJa+
         a7jUr2l3iXBq/tlswE4PUQrQohlcga2qqKCjZMCW0SptCDhM/OE/e/79Sn1a9wKvQRje
         IE5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        fh=U1qLtmS1IG7VpK2MIuKp6eMwn69e1ZCOhfVmoNHMbUk=;
        b=RaHxJapqNYYk+BFd8pZdsw9UaOMpqzlIpGH+hfHZspdHsK6DmQrmVSu9Hm48ASMKmJ
         TuQLEVM9Wub1WWjg8uezH+wP164EjCiIJ2tIFKOSgfP7fcL0Ox82n5tB4omiSK5ZRUAc
         svaXZNPoLKKmADF+LwZaa+KwdZKAUgo2u2j++rea45z8KYiiXt5GNGmGF4+KHbB2cs+V
         08Sk8sVymZFLyKuJBvQolXgUYffDseMXCeuL5QSBBh08pXZSa9WvM0s7Wzu3Xc1X5bou
         dSmPhrSHRKGB5WCdM1gQhjSwkmKVy1cFVKP5JkJ0x1uoXOp7XyrjtfAaUu2BJgBKDeau
         SfQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339834; x=1797944634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        b=vaw+y/ld9ZI1d7ZOWlxrzIhKK+BUyH677TqFDbyKjeBCaC6jCaLjy2IAWHkDJvOCW/
         Fg6J9UPhR+cAU3TpvwsgkrYAwQ97R5NUo8bS+4PGYLw8tT8+6q1WDVdJrX+z24BLPQlk
         DbUJlXAi9B0KohRnD/foNpAJ62Mu7t8VoayVv6ACBbBHmIY7iZRMg5texwZuTFcAVd0U
         u+n9/bsCOKLe/Ind+Nq3anUAg+oWksH59OmfgpfvycNECK0E+agEXMSD5G2x8Qpc4KuX
         eCv/pXwRVyJNc5viCmO9BC6WuR4LTCh6sJBOmfSOcdrG5sOlrESqU8tlBxTTLjS5mwLm
         zQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339834; x=1797944634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        b=e/gqVaDuVhuYIHxoTnmj107JmD/QsojHtnKkjs1XtbBMZ0NfKkID3vthuT7ESee8cD
         Uw7Wla/zKyMBLY6GtlrVYaM/gHRBEKAgDyYscj0w0wWsQp58cT/MrgEd/qO74iIKleI+
         FQU7kCPF8PezljzUGPfiUMHo8u4Vi8szhUAaiqgAnGTYavag5iMDrall68rRpf/KPwsp
         /tnOW2oFNtJgznEqp+5SEmpI21dhP8h/O4hMC7R0+ZHSspLL+iy0MD5rbsVKr7uwkH7o
         cHZ3A83m8Ppr7YKUYYMViEHSx7z9MpC2J3ckZgTvg5ZmwN4OceKpHytsTF+qCcRVdE8Y
         FMXA==
X-Forwarded-Encrypted: i=1; AL+hErGu0Gh8X0AA+hXQhUoudOdVGJ9Uw1pmLnVCBj9xV4df1qcrcUD8+tdk3kmqRXDBkxritfgVwZu71Q/O@vger.kernel.org
X-Gm-Message-State: APuU4Z/arMXrY3g1e6eJ6TfZFIHR3oH0royGMBC7ecAv6llZP8wIw/Na
	gPa9r/AgCqorZcSYKZ8HHzqmFmrA6bA5HMdTp1q9TNYfycUy6uXv2ybBikvjEa/+93bOICAGzTy
	ixXGQxBRhFygfp3NIU+bTqcPjpCKirtE=
X-Gm-Gg: AZFdTZf110XRyrgrU3h7CDF29hgkrDVXXl2sEhEevdaD++fkQsPK3wHCQKRd+pk4NOI
	Si9nKV6pEBxs8oqvjq4K6c92OZnWEmHFIttJLroWdvxtgEG2g8tzP+e0ArMGhL3LLTuCDIimKk9
	ra73ZDbmMpZAATwSNpXQYIQJd48j2Wqu1+tLJuxvZUFs6smXJJ0JEa7AzzvUB2GHJuWXqHOb3Td
	qrnyZ8TEEEyVA7IVTRkC/Y9rBoeCnTleY5CtAVFBFRAccGSG+1NaAvWlRuG8baS89Ey1vlKKEaI
	9xPNwiE/m8y42UkwgxrjjXkA9mM3eeUQZ0wOpw9ZCw6VxH/gV2ky6qsv5zXfJFyewUkhsAwP/A5
	CEGCPSD0EfDcCRgJHZFRJZgedrZTcSWgMQF37JIdpDM9M4qkQWL4wBwcv+RlYu/7x1xE8SkGYjG
	EskPJiGwR4DvcyxW7P/9e7rxFKFQ==
X-Received: by 2002:a05:6820:1508:b0:71d:fb1f:be3d with SMTP id
 006d021491bc7-71dfb1fbf3amr1170093eaf.49.1797339834046; Tue, 15 Dec 2026
 05:03:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-5-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-5-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Tue, 15 Dec 2026 21:03:15 +0800
X-Gm-Features: Aa3M54qqBKRwNr0i8E2XD0qszJ85gTdwCjv9t-RbtYfJpoXGrV5bxsENRrxvLNM
Message-ID: <CAAXyoMOV5sZ_kEuZa4tpcvZTkUrddovuq2eVQP3b_S41dBgL=w@mail.gmail.com>
Subject: Re: [PATCH net-next v19 4/6] dt-bindings: net: dsa: add Motorcomm YT9224
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
>
> Add a device tree binding for the Motorcomm YT9224, a member of the
> YT922x Ethernet switch family. It has 4 internal 2.5GbE PHYs on ports 4-7
> and 2 SerDes ports on ports 0 and 8. Any port can be used as the CPU
> port.
>
> The YT9224 port layout differs from the YT921x family described by
> motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
> give it its own binding instead of extending the existing one. This
> also avoids the dt_binding_check failure caused by yt921x.yaml
> declaring compatible as a const for motorcomm,yt9215.
>
> Also add the new binding file to the Motorcomm YT921x switch driver
> MAINTAINERS entry so that it is covered by get_maintainer.pl.
>
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
> ---
>  .../bindings/net/dsa/motorcomm,yt9224.yaml    | 140 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 141 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/dsa/motorcomm,y=
t9224.yaml

I think sashiko is correct, add compatible to motorcomm,yt921x.yaml
and fix the descriptions for mdio[-external].
