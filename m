Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615514;
	b=eiZBnRqSHhJM75+WGSX46xLuMyxi/jqTX+0QGkFVuCo67q+vPJYPGyQDXHwlj1Mi4e4u
	 wPtD+wmYL+MflzDCL0LZPLDAY6f9utUEE3zOQPXizBmxw69OfV3FozMRPX7VvsTA1Jw9A
	 yN0lGaU7JHo/UpyLy1bEwQ5dEiUXDiaOPVkk+pYbpJoHD1tyhfw7VcVlQA5xjiod5Vl5C
	 nEGrbT+DsYc1h8dtdVJLcHFWam4tloiEC+tSwGlr8CAYkyiQnJG0xCnth8V2xiToJUAZI
	 /X6y6s9LG4NacAlwbVcxWJEVU7PhhiGiv4sprU+fYolhdpVGIpXoaZkMaTmFkkpsqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=U774z92+yojYQpmo10n6fddLoOG4scbEx1T2GqHg9zw=;
	b=mv8ZGHHx5Zo47ygWEblBv3jfUhGGvSjfWO0WBZNeWrX7Qp0SwnBVt/hN779nePeHR+Ti
	 ezDF0+G+CzLkg4HzRgCE9+Fwft2697D+poCk6Fx9ecrk0rt7JWjRzMClSNEv0KMFFX+Br
	 vbnb7SK7oygDmeqYxzOgzkbcF26PJ85rWGvHTfuojNbLnxAKTmPjijtCvlI64jVOUC6RN
	 oyMrWuxCmToxtOt5Plk0zjHZRrE/1jskY/eIgu0V1guDkAUPXL34mULRSXjnNrsZ6E9M8
	 7b2SBbnn34XcOU+HH5MtUHKOQ/+NO/TkdWs05x3osexxl7Dj0JrEc5vZaH6k2jo3KZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrC8TtOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CE2606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrC8TtOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42DA1F00936;
	Mon,  7 Dec 2026 03:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615513;
	bh=U774z92+yojYQpmo10n6fddLoOG4scbEx1T2GqHg9zw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrC8TtOevEjjRmX2p/2WIVrQXxX8W5SzN6NBX3cHxYX7IPsO0ybzQ+RXTeOcDlcUl
	 kyY5ITe/b6RR1WCOyzytvHqQJK+rvpkd5t4v+1YeW3YFtZ45q4Y2l06f4ALlXvSVF0
	 kxhDboAiJXDgbJQ/EVIzJYpyJ2tVJuo2voge3ocFTwNUbBWBJmcEuJr7TZiSqCJzCv
	 JMcAcvV9HXIig9rWiKAWTl2yn/m/tF37gvoXnnOs0m16brCi66RKEAmasprnbPwuuW
	 PX+9Hi1g5kDUGkct5DW5wLnIMfwztv6iohNf4qdAjJPgW2vQl5s0Z24pOLQph8hgeJ
	 lIOxJBIu/DKoQ==
Message-ID: <sashiko-outbox-253244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/3] arm64: dts: qcom: x1e80100-dell-xps13-9345:
 introduce EC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksandrs Vinarskis" <alex@vinarskis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-dell-xps-9345-ec-v9-3-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
 <20261207-dell-xps-9345-ec-v9-3-682283292169@vinarskis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:51:53 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: level-triggered EC IRQ with no-op
  IRQ_HANDLED handler
- [Low] arm64: dts: qcom: commit message describes VADC IIO changes as
  thermal zones
--

commit 173bf8ab806442a8d97d5c6be919066fa01d7cbb
Author: Aleksandrs Vinarskis <alex@vinarskis.com>

arm64: dts: qcom: x1e80100-dell-xps13-9345: introduce EC

This commit enables i2c5, adds the Dell XPS 13 9345 embedded controller
node with its GPIO 66 interrupt and pmk8550_vadc IIO channels, and adds
label properties to seven pmk8550_vadc channels.

> Describe embedded controller, its interrupt and required thermal zones.
> Add user-friendly labels for know thermal zones.

[Severity: Low]
Does the commit message accurately describe the pmk8550_vadc changes?

The thermal-zones nodes were already added in commit 1738fe52e5fd
("arm64: dts: qcom: x1e80100-dell-xps13-9345: Add thermal zones") and
are untouched here.  This patch wires the pmk8550_vadc IIO channels to
embedded-controller@3b and adds channel label properties.

Those label properties are exposed as IIO channel labels by
adc5_gen3_read_label(), whereas thermal_of_zone_register() names thermal
zones from the thermal-zones child node names.

> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch=
/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> index bb7d91ed08ba4..e69a433e9f8bf 100644
> --- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> @@ -898,8 +898,32 @@ retimer_ss0_con_sbu_out: endpoint {
> =20
>  &i2c5 {
>  	clock-frequency =3D <100000>;
> -	status =3D "disabled";
> -	/* EC @0x3b */
> +	status =3D "okay";
> +
> +	embedded-controller@3b {
> +		compatible =3D "dell,xps13-9345-ec";
> +		reg =3D <0x3b>;
> +
> +		interrupts-extended =3D <&tlmm 66 IRQ_TYPE_LEVEL_LOW>;

[Severity: Medium]
Can configuring GPIO 66 as IRQ_TYPE_LEVEL_LOW cause an interrupt storm?

dell_xps_ec_probe() in drivers/platform/arm64/dell-xps-ec.c requests
client->irq with IRQF_ONESHOT, and dell_xps_ec_irq_handler() only calls
dev_dbg() before returning IRQ_HANDLED without acknowledging the EC over
I2C.

If the EC holds GPIO 66 low until acknowledged (or while the lid is
closed), unmasking the level-triggered line in irq_finalize_oneshot()
immediately re-triggers the IRQ in a tight loop.  Because the handler
returns IRQ_HANDLED, note_interrupt() never disables the line.

Consider holding off on enabling the IRQ (or returning IRQ_NONE) until
EC event acknowledgement is implemented, or using IRQ_TYPE_EDGE_FALLING
if the EC only emits a falling-edge pulse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dell-xps-9=
345-ec-v9-0-682283292169@vinarskis.com?part=3D3
