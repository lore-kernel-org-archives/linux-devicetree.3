Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115992;
	b=k6erN70WAox5C2CopGcg1Wk52sH5a4LNnGY03tDqKH1jEERXl3cDilt/2YkMOYyYCUzE
	 PrGvWrC/DdwVdIqiUzbbRvi+OOJHa2pXLDWGQjKvRM3jIAlfRAHe88Sd7Sv51b9JERLDo
	 pqZNsOapJ1A6ZzfgKEO4ImxR7HQ1vbhlSCEom4STDKKOD1yAbc2bjF1SR+x4mV68LurT2
	 CQodOMYGUDi5KyuK8qdnzPsEiiHf2EUyqr1jaVA0wZIRV/ejyuAV+iqUB9TrfI9f6kMIJ
	 PiG8f6N+/pydhvxXpi5mJlkYKyy7YQZudxz85b1RW9up94GQ9IwW7Rst5EzIvDIBW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c+276i/oFWJoXD6T2cxgikbF9VF8ynbvyzOm6+a2RQw=;
	b=OAQC3b/kD3yUYIT+GnzTTQBk45IXcqYCE5/Bpt6PyK2mBJYrdXUlL5JEvfY+80S9lipi
	 XbVlU/PCDfxyW+FjykdXA7gT8m2Im4idZ5kY8LPPkvndhxMHsW93sduYfHjifBE/3qmaV
	 Ri5wiM39lnVpuOlyYgfXmkbaKQ6o8WeFng4tBORAZBDJAUtAcrTwLArI4zyegh/hPZw9V
	 SSsjPsomf6T4ii3I8tdo8lfQObhV/qzrEs3PIcrssv18lBIAU6DxH/sF8ZWgyGgYYAvS+
	 vmC0zA+/fKYFJMmxMa6jO5BJcL0rzJtNxUXE/IE8I9ODVWTagMu6orDBvWVdk6mFSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrGGS4Ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A405F606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrGGS4Ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24DDA1F00936;
	Sat, 12 Dec 2026 22:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115992;
	bh=c+276i/oFWJoXD6T2cxgikbF9VF8ynbvyzOm6+a2RQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrGGS4UxSggnPV9BC1SqdVW0WMhugFTrSkA8gA0nkjA1soPhbaFuSlMIz6P/rDKxU
	 SVe6oPaWEsWsgXJdx+fngThnR/kpU/jqXAXwC+jU/6ueW99eEqKm0NznKcF9i7JNt0
	 EmQB/fGjgjl6Jnmpa8xgKSWQyPLF997W1ljmeetOAnLQG1h91m+LYuZa7WIZTN8GW0
	 qtmNxKB8ZexJMEWdJ9xdhbdckCu3/5ZCrbz4BHNW7GUthW3ElvDsfwCzXoBPxcaWwf
	 uytr7p5H2W94OE5WzJ1zsUbWeutID9RH5I7P8Exdw+qD2KP8LP0Z7HvNCLkeYatRan
	 nBuQEvifAa1fQ==
Message-ID: <sashiko-outbox-266109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to
 charger
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
References: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 22:53:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: bq27441_fg defers permanently without
  charger/RRADC drivers
--

commit e63244c40c15851db482055c8ce869de58848a5e
Author: David Heidelberg <david@ixit.cz>

arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to charger

This commit adds a power-supplies reference to pmi8998_charger on the
bq27441 fuel gauge node in the OnePlus 6 / 6T common device tree.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
> index 4996ce24fee36..a42beda065703 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
> @@ -511,6 +511,8 @@ &i2c10 {
>  	bq27441_fg: bq27441-battery@55 {
>  		compatible =3D "ti,bq27411";
>  		reg =3D <0x55>;
> +
> +		power-supplies =3D <&pmi8998_charger>;

[Severity: Medium]
Does this cause bq27441_fg to defer probing permanently on arm64 defconfig?

power-supplies is a non-optional fw_devlink supplier in
of_supplier_bindings, and __power_supply_register() ->
power_supply_check_supplies() returns -EPROBE_DEFER indefinitely whenever
a referenced fwnode has not registered a power supply.

pmi8998_charger needs CONFIG_CHARGER_QCOM_SMB2, and smb_probe() also
requests the usbin_v and usbin_i IIO channels from pmi8998_rradc
(CONFIG_QCOM_SPMI_RRADC).

arch/arm64/configs/defconfig enables CONFIG_BATTERY_BQ27XXX=3Dy but neither
of those two drivers, so booting this DTB on defconfig loses battery and
fuel-gauge reporting on OnePlus 6 and 6T.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-oneplus-li=
nk-bq-fg-v1-1-e76962a874f0@ixit.cz?part=3D1
