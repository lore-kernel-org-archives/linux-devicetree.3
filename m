Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409994;
	b=WOH16ROGoCrJ5OxNQhlECtXFAJS5s1tDiMs7Cy8uOSR6jyq2rjHRxWPfSQ3BcO6fBBui
	 pUM6Pftw/CcHbVt7fIZFaUd8TIsk06+WRCLmchQ4rPreMOuzSL5VaNRRrC3OLoqBUN5/W
	 6ppq5kUNqC4nuji6gA9sxTPX8qnAa+9WooAjmqp0zINgu+kf8CGoN+xq5Pcbp1Pad0hgU
	 31R4lmW0Mib5wUw7oP7WGMiWqmpzOa9XJcpwFVw/V/JREDFGXvQMMdt2L0B6r7a/2+pcH
	 O9CIAlpoL49j6PINcATcv62sGvCu4P4sdAb0M0dz/PqFqaxIxBf8zyshRuP6ZUOLM3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
	b=iL0TgY7El8ciDuRpAnihv40OxjWi7PwMICSaMNIgw203atVqEqU/6qdZFe7tOadxRSln
	 SpBZ5FBwkTz4ukNWJepK9pg+npBJ4r+UI+69xMc0LJ0HkrNMAvq97U6oZhF3XJ5C+Xb0z
	 /+cLAQDW/zseoo83wG/FWvaDMQDn1notX2ny3QyDTjx6mzEij4FohKMMMDy9fg/VV7Its
	 9FenNNLcraGU2PNnaEquzfup/cbc+W5mjiG3bAaT0enu3c7llGBrRAajOzflJ8VyReiNl
	 3cxZkuMB685VKmyK6YuP9mzicWm0wj1tC7KqmPUOilrM6fTfT9FmS+Dnm3ya2awSA2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=g8eSBDOe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0141B606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0141B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=g8eSBDOe
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c527383d51eso283225966b.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409992; cv=none;
        d=google.com; s=arc-20260327;
        b=ZUCs2pGREgqh6Bw2cofLubBSW9ubqwOvigGy6Uey47/yR644IB6Ee2mUbUM3Wcc/yV
         hu6ZWJGncUXy8SUnh1MhdyHt1AmGdRTJcDXsauQIn+vooZUhtN5darRewSFyhYNQL7Ps
         E+1Yr/kGX1BZbzuH4xarGRKVDR7qtorG2XoB/GNexhhzy/YYN+mIBK04tGvuQdF2HiQl
         JAHJd/IPIh3DkLyRFAweGQLncgPJvQkgPYiiA2RWcVHSIavRsCC5iWmvPTjHXwiN8Yfj
         lw3RO/+6HdjSpaJQVkL5SipxT+59Lvui0MUZ4UQ39Hel7w1MUU4bGiSlxk98VaOMevWl
         enAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        fh=K3HSERT00WCWcE4j5/01nkXQJRRaep+oApfdL2UYrqM=;
        b=qorR0gZF8L4r2sN8ic3QEgWpAS0Pny8O6x6D/0/tOkD6sGDCTHZN5FjkG9PGkeAkc9
         lOBEYoGKlMXQ6mxn+x7M7KaU6Ej5/uObA4uIWOEoZXx87QKEj54UZrVTJqUKLQlNLgll
         nWDOQvqeOcTVlq3XmBHaVNC4Em7C+tGTngWrNkEQPiwyn/eoMhpN5X2Mv2EXd9lViBNK
         N6Gp8OWVjWQb0jl1oUjNnIETx0RJ8oIuyjCTUYfdIp4LBwLnK/nh4OAMSDarImcOwxQT
         ge59I1BTja5JVSMAlSub+bbjoSRf5ciT/+H2+40UOszNDjikfgBpO3q74fuofDBmBHCy
         SooA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409992; x=1798014792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=g8eSBDOe7BSCVLMiMck6x7NWu3mrQxZLCLXlTPXXsqdv4RkHAUnPs0u6UoCiZazk7f
         8nzfIQuvRaKGEQk6LbyWqANd6bmC+SlvO8GkjS+mBV743iVUBYExmfBPVhx1VqPZnnOS
         ZrR2EK6cpjU303UAydi54XA4AW1a53dmGRtrhOdB8yfoXHyDkzEpKuWk+9xraWPL2Ngz
         okobNTv0AxzibHjWZBD8amd50n57Ak7kgGANgwb7ycYn8kT02gfCwhDVymrpeoHP/RFE
         lRrzN4yVRc3PMxSMBPaNEdIfn8E1TNi4qsiRDCY6oaatdhxlGtzs+fz6KefVRueBawLq
         Qs4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409992; x=1798014792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjlaFKP9K16QF2XRQP0Hac4xXuNNyA/1vL4Srdlm1A0=;
        b=06/rjgtpDO1+9rbxfTU6cVCD3FhCdgeYAbx2LwjryvVUUWTdedsEsnT6n32cK1aret
         62+wE99kdDwq17aG0qGgwqcJmCksB12LKiJpNmMGlwv/VKx7wEdsgXpHy1O9wxn8vE9G
         1dyNjDbHfYT6OqpirEg3up9kiokoqtKfULnC7Pug0wn6oS/m4iNKuKqSOUJlbDFDvpW1
         je8L+FODU/CFNKFNO6RSfn4C8IYMgpZ++RKj3Qzsm5zvKgeWLbdEuS8Kuw+AbPLxqPsT
         P4fqNppvXYuMbtuU/ThojeyW5uGSDLxb7y0DNkTTPNegPn0s+QwOjJYAKgbkYlLR+Kg3
         yDKg==
X-Forwarded-Encrypted: i=1; AL+hErFUDCFgQpoc3iuzco/LqfB63UZU257SVQaRGjDd0LTFi+270HJlmDWICmm1WiKpeXRM7SeD4RmyZztj@vger.kernel.org
X-Gm-Message-State: AB4q+uGP4OEN+gwgZYL6zj/TBgSt1wCqsgQ2mM73oEVde2ktSyjuTLLI
	jxlVm8U4jrtKUesTHjdJXWbdlvbz4d+NIsfJ6ERPcSlqLTyJupPXTuOjsRvO8Q3uiIGKn40MNPk
	kr+d0UEBMDPsOMVYPxnvzETX3K34aW5iW3bCojEqV4A==
X-Gm-Gg: AZFdTZfHjebb5y4q9hEOalEESN8iIR3+i2HhdoOEqPuJKWg8TnlADUzlkSncubmBtsh
	gzx8MRj/78GkjCzm4JDpkGLCVWvwSAvhzvTPWNTogyMnI4TUrHtfqOS9II+ISBv3xSrKW1vB0mN
	CPI9EEBQvIm1P+QQrG3SmofmJs9FvXANA6TafdxpWLUiXrfM2UYTw1XB/eabpMbXECpoUWmxo1R
	7tzQV/p67z7yr+Cqr3G+PlZ43uhS+rOM9HyN8F6EQ7J173+VsxBXy+UDoqrs70jkEKGuZHzK18u
	t+xbBBT8rjETZjegGUO8xd5OyuKEpOG9mSTmm0yPzCjN27KQt2u1uVOyTnzyoDTlnomWCSh9H1j
	BDDMtBBElFIyUxCkCMykScFVLPHDJY7kNFJJHguUJ2c53WLEpYvqXLX5Qri88UjkKp2mxG7U7j9
	BELcvUKzPkkmhtMw==
X-Received: by 2002:a17:907:944b:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c5674a79d52mr112905366b.0.1797409992279; Wed, 16 Dec 2026
 00:33:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
In-Reply-To: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:33:04 +0400
X-Gm-Features: Aa3M54pQ830Q9mz0MZJQLNbSEk6yfSYmqludUd5nsor4Dyl52w6QssTG_4D5GMQ
Message-ID: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi
 NEO3 Plus
To: Nikolay Vostrikov <anergo@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolay,

On Mon, Dec 14, 2026 at 7:59=E2=80=AFPM Nikolay Vostrikov <anergo@gmail.com=
> wrote:
>
> The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
> Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
> DWC3. R3922 pulls the ID pin low for host operation.
>
> The USB_HOST_5V switch supplies this connector, but its regulator
> is assigned to the separate host port used by EHCI and OHCI.
> This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
> and configure DWC3 as a fixed host without the extcon reference.
>
> Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 =
Plus board")
> Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_260=
1_SCH.pdf#page=3D15
> Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
> ---
> Hi Heiko and Jonas,
>
> I based this change on the Rockchip v7.5-armsoc/dts64 branch.
> The schematic for PCB 2601 shows the SoC connections on page 7,
> GPIO4_B5 on page 9 and the connector and power switch on page 15.
>
> I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
> with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
> used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
> and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
> SSD reads and a reboot with the SSD attached. I did not test the
> Type-C data path.
>
> For these tests I kept the VO bus active to work around an early
> boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
> the RK3528 VO bus active". This DTS change applies independently.
>
> I built the DTB on the Rockchip branch and ran dt-validate on it.
> The only W=3D1 dtc warning concerns /soc in rk3528.dtsi and is
> present with and without this change.
>
> I used OpenAI Codex to help compare the schematic with the DTS,
> draft the change and commit message, and check the UART logs.
>
> Thanks,
> Nikolay
>
>  arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/a=
rch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> index 26f7aa4fe1ae..24bd7ce98760 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
> @@ -78,7 +78,7 @@
>  };
>
>  &usb_host0_xhci {
> -       extcon =3D <&usb2phy>;
> +       dr_mode =3D "host";
>         status =3D "okay";
>  };
>
> @@ -87,10 +87,10 @@
>  };
>
>  &usb2phy_host {
> -       phy-supply =3D <&usb_host_5v>;
>         status =3D "okay";
>  };
>
>  &usb2phy_otg {
> +       phy-supply =3D <&usb_host_5v>;

Why phy-supply though? If this regulator only feeds the connector's
VBUS, you can use a connector node with compatible =3D "usb-a-connector"
and vbus-supply =3D <&usb_host_5v>. It doesn't really power the PHY,
does it?

Best regards,
Alexey
