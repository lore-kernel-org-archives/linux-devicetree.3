Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856769;
	b=gJfM6etfRVz2OI3xgZlXq6AbhxKrXr3Yoj0UXjEY53Skao/gJl9Pd8OZ3uyeXfZ5VP95
	 GrQty1CyVGRic0zIBWxMBKbhP3j2yS2j40bVUq4lJ4tF2UC4d1iMyCi1YWj1uizXWfGNU
	 wfYaosJ81t4SwkF0WKDLc/kMo+ysYQ0KLLCdTwytw5Wdnw/toi9ncRPJ3OYdfwcljcIOg
	 TtJ6/c4evRExJIYXshLiyGQc9P6wIB7LO1FivLuZiGBY7n0m2TqsNyMpuwRQu5gB5Qlmk
	 efuDgjF1X0SNBfSAyvU/IAZ4hW46lWvmGravTIG0Xnk5b/AfxR/DgYGMKWvIjVVdFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856769;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:Mime-Version:Content-Transfer-Encoding:X-Mailer:References:
	 In-Reply-To;
	bh=1iqxrCsc3NMdCHPFYEbyjwewo7ZSjQOKmsx6PMAixSM=;
	b=aQqpj+5AEckqZ28trvI5ex3c3mWYFQYyCRof6iHSHDer5bO0fwDWvP6QXOepuJXdEX+U
	 XLWU0m7CYdMTqUUA1VbiMPMqecRlLT4vPP0O6sCC6ds3M8L7o2xxt92hFlPP/Z4lKGiy3
	 UVbTujmreHB280lqVbw/Ed28bgdM1vVHxDVh2Y2gWIvqRXemyiE+2T4XqO2RMWy+siOhX
	 +d8qBzNw8rI01ExMUodQvEIpswWUByW76tYYii4ULoDUgHUjXoTs3WYmBfUxzvUMhD+rX
	 A+Mb/WldPVZ5TdksvzjAJ6QDAJNJi3NRfTjDpNqqpDjL71lfuI9yfN0bgizZ8Pno22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=gCHgTQ+i;
	arc=none smtp.remote-ip=95.215.58.116
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA0C606A695
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA0C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=gCHgTQ+i
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cq4iAQDrHhJIV7Q8Y7lzxWZV+4CBy488Eq+6oHZK6yM=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797856765; v=1; x=1798461565;
 b=gCHgTQ+iIs7zdjQsuoSetu99/Gv/T0EjupRk1hTVos6banv+DYRC+MiGDUcG3tuaF8qbVETR
 yd+a2DTXNTb247RkSvtyjW/9BS+URZiA7mQv9kvokphDsu5aFeEFIjizmWmJXaNezPzmGYoLU7p
 A5WcI7rOmbBV/I4mdOKmIDWW2xljtIoon+Ls+0oGBBxu0K0fZqQBpaHI9KHW15GYUKA+Vvol2Up
 ViAvUhQIFeBTd+9+e23abTeoYhzp5Dqe2h3hBH+uuby6Qr8ZltpxW+7ZM2t+6KxXB5CJyC3x//A
 GnJAXGAHLwQQvIOAKw6aIz6UZv5aBGrw7Pstt3+s535jg==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 079f320808a4a6e7;
	Mon, 21 Dec 2026 12:39:25 +0000
X-Mizu-Trace-ID: 079f320808a4a6e7
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 13:39:23 +0100
Message-Id: <DNQF1713AMH4.2E6D97ZJDBGXY@cknow-tech.com>
Cc: <linux-rockchip@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH] arm64: dts: rockchip: rk3568: specify PCIe3 PHY
 firmware
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Shawn Lin" <shawn.lin@rock-chips.com>, "Heiko Stuebner"
 <heiko@sntech.de>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261219064835.907584-1-shawn.lin@rock-chips.com>
In-Reply-To: <20261219064835.907584-1-shawn.lin@rock-chips.com>

On Sat Dec 19, 2026 at 7:48 AM CET, Shawn Lin wrote:
> The RK3568 PCIe3 PHY can load an updated firmware into its internal
> SRAM during initialization.  Without it the PHY may come up with a stale
> microcode and fail to establish a stable link.
>
> The firmware file is available in the linux-firmware repository as
> rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw.=20

Available in Debian in the ``firmware-misc-nonfree`` package since
version 20261019-1.

> Set firmware-name so the PHY driver loads it during init.

I booted a kernel with this patch and the 2 related PHY patches and with
the above mentioned firmware package installed on my NanoPi-R5S (RK3568).
I 'still' got this warning:

[    5.771034] rockchip-snps-pcie3-phy fe8c0000.phy: Direct firmware load f=
or rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw failed with error -2

``lsinitramfs /boot/initrd.img-<version> | grep "firmware/rockchip"``
showed me the firmware file was NOT included in initramfs.

So I created ``/etc/initramfs-tools/hooks/include-pcie3-fw.sh`` with the
'Header' as described in ``man 7 initramfs-tools`` and then added:
``add_firmware 'rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw'``
to it and made the file executable.

When I then ran ``update-initramfs -u -k 7.4-rc7+unreleased-arm64-cknow``,
``lsinitramfs`` showed it was then included.

When I then rebooted, I no longer saw the kernel warning mentioned above.

Adding ``dyndbg=3D"func fw_log_firmware_info +p"`` to cmdline resulted in:

[    5.555212] rockchip-snps-pcie3-phy fe8c0000.phy: Loaded FW: rockchip/pc=
ie3-t22-c8g2-1.6.3-202a-p7.fw, sha256: fe7b716cd30a9cd30012614a5df704916e25=
e4c6615b9705d861c891c1c3ecff

So feel free to include

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPi-R5S

Cheers,
  Diederik

> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
>  arch/arm64/boot/dts/rockchip/rk3568.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index c8f846e5ad9b..7a526c83d6f1 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -151,6 +151,7 @@ pcie30phy: phy@fe8c0000 {
>  		clocks =3D <&pmucru CLK_PCIE30PHY_REF_M>, <&pmucru CLK_PCIE30PHY_REF_N=
>,
>  			 <&cru PCLK_PCIE30PHY>;
>  		clock-names =3D "refclk_m", "refclk_n", "pclk";
> +		firmware-name =3D "rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw";
>  		resets =3D <&cru SRST_PCIE30PHY>;
>  		reset-names =3D "phy";
>  		rockchip,phy-grf =3D <&pcie30_phy_grf>;


