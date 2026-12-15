Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377934;
	b=BnC3kkOpX3PT3yrZkJb4yV03+2OZm4N4jj9eCPswwhBkvt2wImYEpeAAKCz429oXS/ra
	 N9wdI5xwRaOaovsssE/t0ePZhf4yi/mxPqCzcCZ/KWGEFKZ+5UfcPP8xtt+7kuCBOjPL7
	 YEHwVfAJ1j3q4V6bgtCHDzO7YsF7ANTujsBvdO3ojKZ/oVrUCxNnLEaccXUEu66Iww9uV
	 gD6ELoVzTMKHFxUNqSx9O0eNJOLxAmRl93Rir3S5zadk/Vrvx0BDYoy1taJcwTkl1Qj6d
	 kRDPaIfGbA2w4Wc5Q2QI9G5CEWpyqf7T++anE0P5TFrHS7bkW/4Io3tNHpbRWtcwh/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cY0ctgq+mZJ/oiQBiNXYSoY2OHZEvBEHtQjrLzmqnps=;
	b=arWrDVg23vGN/AyDmJBIajEonG5NoxwUvrQnL2hIIDpTVoWJp2BqyIa9FEtg9Sqo978z
	 7weNFg9o2Axx6oJ5yx3VoXr7esxXzFv2qVO8WDA0kg8BY8mtK37l2fBJ6EnwoTCbSrLB1
	 66rg46AnGtjz+CAidX+rrQCgLTLKO153wiIfH28nXXvQqBJOAMEfmzrKis6n9pVJmnSgz
	 N57Ch9XjFosdR9sAwyEMqRSju4LMpUKtwuW2OdRISX0MxhhLN0hyC7QtNZHSO6dnrC/13
	 pCWHGzt4rzeIgn91/f4FzBleYI05vCVXWPsVv/cnwuHMRyVCH/ADRmrSWvZoqUFbNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fx2UDjN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA33606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx2UDjN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6311F00936;
	Tue, 15 Dec 2026 23:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377933;
	bh=cY0ctgq+mZJ/oiQBiNXYSoY2OHZEvBEHtQjrLzmqnps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fx2UDjN/M1/jhNONELSVfiOY3tKZxC9tAp23c+1o7m/JybMsyD1Bh4xqhwD0tSh1/
	 u3EPNwOZcbdfcEvZvFKld602Ga2FWUzJQjsQf1ufWivRNIIZZryrRCNwzZOtLPYxs8
	 rWxZScISDv6NiewiqhBXBaIfrVMaBItSDG1YINN10VWqEMGClGIjFG1r9wKOspkSn9
	 zAgTebFEXRxYZ3r6XDPDgqv4pJo89NT+WJLz9yUZ5ilGln94xkHnUz3DbCTEHHVcIT
	 RAgdpbB91JXclmF2aAp78xqleFhFu0VHAlySHTABEgtdA0sZC4MZs+CJjdKygMTtng
	 fefP4L/KLI9dw==
Message-ID: <sashiko-outbox-271616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 08/15] net: ethernet: oa_tc6: Drop frames
 if footer has FD bit set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvamani Rajagopal" <Selvamani.Rajagopal@onsemi.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-s2500-mac-phy-support-v14-8-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-8-75475944266b@onsemi.com>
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
Date: Tue, 15 Dec 2026 23:38:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: oa_tc6: oa_tc6_prcs_rx_chunk_payload() mishandles 1-byte
  FD frames
--

commit 3399d2d6d81b29bdb80d02cca61b932fbbdd6d5b
Author: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

net: ethernet: oa_tc6: Drop frames if footer has FD bit set

This commit checks the Frame Drop (FD) bit in receive data footers,
discards the affected frame, and counts it in rx_errors. It also
documents the FD accounting behavior in oa-tc6-framework.rst.

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethe=
rnet/oa_tc6/oa_tc6_main.c
> index 3bb274d0f647d..6a02e264ec838 100644
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c

[ ... ]

> @@ -1194,6 +1195,28 @@ static int oa_tc6_prcs_rx_chunk_payload(struct oa_=
tc6 *tc6, u8 *data,
>  	if (tc6->wait_until_start_valid)
>  		return 0;
> =20
> +	/* Drop the frame, if footer sets FD bit. Checking FD bit
> +	 * becomes important, when cut-through operation is enabled.
> +	 */
> +	if (end_valid && frame_drop) {
> +		/* Any buffered frame precedes this complete frame. */
> +		if (start_valid && start_byte_offset < end_byte_offset) {
> +			tc6->netdev->stats.rx_errors++;
> +			oa_tc6_cleanup_ongoing_rx_skb(tc6);
> +			return 0;
> +		}
> +
> +		/* Recovery may have already discarded the buffered frame. */
> +		if (tc6->rx_skb) {
> +			tc6->netdev->stats.rx_errors++;
> +			oa_tc6_free_rx_skb(tc6);
> +		}
> +
> +		/* The chunk carries only the end of the dropped frame. */
> +		if (!start_valid)
> +			return 0;
> +	}

[Severity: Medium]
Can this strict less-than check mishandle a 1-byte dropped frame where
start_byte_offset equals end_byte_offset?

Both offsets are inclusive, so a 1-byte frame aborted in cut-through
arrives with start_valid, end_valid, frame_drop set, and equal offsets.
When tc6->rx_skb is NULL, this skips rx_errors accounting and exits the
frame_drop block because start_valid is true.

None of the later branches match either, so control falls through to
oa_tc6_prcs_ongoing_rx_frame() and returns -EAGAIN.  In
oa_tc6_process_spi_data_rx_buf(), that runs oa_tc6_look_for_new_frame()
after the loop and discards any partial RX frame started in later chunks.

Changing the check to start_byte_offset <=3D end_byte_offset handles
1-byte dropped frames here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-s2500-mac-=
phy-support-v14-0-75475944266b@onsemi.com?part=3D8
