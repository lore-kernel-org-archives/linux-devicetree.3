Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350206;
	b=IyqxtHg4cEIGALwmLHfPbERNrB+y6YS8bpzNMYTdGBU+9X561INEXDwPkQfM04+439B+
	 2DZjyDYo9K9s1NThvhqVU3kPowCsuyboNAnamBR611Sa6Fem0EBB2TWCI/MGOVAKuV1VV
	 5rHqHUEpCxWBpyji6NvFXKzETINUREzjCsQI1efTDnF53xqGnQlqooFdmTxe1YstA4Jle
	 nKMtnCYOXHA6ZCF7FBsrlGMPRjytULzgZ70in8P6dpnG7ahKtGi2800LHO179n9vpC58l
	 rtCLuIayv3V+6iz+vSqsYp3jEaaE0hVhNwatspEZlGI9Vmohxbga/Ukv+psWC+7UVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AbFyBxTK07NxmeJ1cUgzNGyIiRYO9t+ueKVvoFfdxis=;
	b=vwD4lYzluXj7N/jSqh1eyOtdHKQ4HEiysZC2nX5MHeo5ygSlXRMsFMBgSqqy63hKIKEq
	 6oi9ID6wmpyJTUWx1BbEfOMZxL/+2WXOuLTzLzWAVcAnSbOqd2Cj5ZFoAXD3niij/Or/j
	 IljKeMZKYXZ3mwOVMBtnb2sOi5ZPlKVg0DU7nNQwawtBUJ1xzgcORkd5YQzqOoxoiYUqz
	 jB/hNxtluhXMJNZLy5tcqZ2wdnF6joEv9ZLRkZtbYYrO1XADelVKuKGkS/31MY9IZNW+b
	 5b1PV9j6jLQP9uxJgDVPtfrOUEAdhAxS5FXZ5utVWxK/1WrbJcpKnmscxvyOjW/flpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeyNn79F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C0D606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 02:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeyNn79F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B51E1F000C2;
	Fri,  4 Dec 2026 02:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350206;
	bh=AbFyBxTK07NxmeJ1cUgzNGyIiRYO9t+ueKVvoFfdxis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AeyNn79FILn1RufXz0UBbngW54+2kkesfxyqL3qG/pHF+6GjLaHjQCAWuUiiGC1l/
	 QOcFU3KLfmu+u9l5CGDKpABmRP0TKTR05VUYRCSEoWiU4TapV+GHwUxVoSB5YbDNIp
	 Hro2Qb5DX1yrMrmZ1biVqt0Q6qd1TXLQdXbBtFIcFBQLkgoQCrCSnBqVuJJrSm/wod
	 8AMAB0m/ydO9xst+h7NpONedOdhV7u3Ppl4easdbQYZWQsCZPYgOnrBWtRFNlMwZFS
	 sdmcSrFJN4zhMF1AEU4Q7b35p9USzbvjZN3TWrqFGEKLvXRjQ1eB9Ze0pGGl2uBUnk
	 FuMEzlpWYUIQQ==
Message-ID: <sashiko-outbox-248950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] mmc: sdhci-cadence: abort failed tuning command
 on SD6HC
Reply-To: sashiko-reviews@lists.linux.dev
To: tze.yee.ng@altera.com, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-sd_cadence_ddr50_v3-v5-1-103e98bb8b29@altera.com>
References: <20261203-sd_cadence_ddr50_v3-v5-0-103e98bb8b29@altera.com>
 <20261203-sd_cadence_ddr50_v3-v5-1-103e98bb8b29@altera.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:10:05 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: sdhci-cadence: missing Fixes trailer for SD6HC tuning abort
  fix
--

commit 2a357893e0881a329bbcb7ce6ce7a8847e2a31c2
Author: Tze Yee Ng <tze.yee.ng@altera.com>

> mmc: sdhci-cadence: abort failed tuning command on SD6HC
>
> SD6HC uses a software tuning loop that calls mmc_send_tuning() for every
> tap but never aborts a command that fails. When a CMD21 fails with a
> command error the eMMC can remain in the Data state and reject the next
> command, so the CMD6 that mmc_select_hs400() issues right after tuning
> times out.
>
> Request the command error from mmc_send_tuning() and, on a command
> error, abort the tuning command with mmc_send_abort_tuning(). This
> matches the generic sdhci tuning path. SD is unaffected because
> mmc_send_abort_tuning() only acts on the CMD21 tuning command and is a
> no-op for the SD CMD19 one.
>
> sdhci_cdns_execute_tuning() is shared with SD4HC, so limit the abort to
> SD6HC (SDHCI_SPEC_420 and later); only SD6HC has been tested and SD4HC
> can opt in once validated.
>
> Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>

[Severity: Low]
This fixes a functional bug in SD6HC eMMC tuning where failed CMD21
commands are not aborted.  Should this include:

  Fixes: 882fb340a956 ("mmc: sdhci-cadence: add Cadence SD6HC support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-sd_cadence=
_ddr50_v3-v5-0-103e98bb8b29@altera.com?part=3D1
