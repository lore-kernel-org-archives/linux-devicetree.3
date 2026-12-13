Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182664;
	b=RoScQm+OzASZ0IpwSDyCZfHaFcpIgolbMZELxFQFKe60kaFZ6UNfAplEqtuKQ60Tb5uQ
	 Dm7vfP3ZxFuKHxVU7QyWzad0jdQXk/PPZxeDnfkkilp6DRNxKVmOMnJRUc8FyKbrxSrRo
	 gx/I9/Fo3SnuC0t7jztzjltvTle++/O/9q2BZQ56ji2UFcP+E0NDYYfRfS8p0MC5P8Ieb
	 ld/L4/Fi5N2kdOVmqbhGVmMH9TJCki51nPJV0hWv+1UXDJ1ew2TNqRNjh5AfqetI+RXbT
	 P26O82uL6SsV3QzwfQvPR+1dGfy81h3OMkz179gF7AYsDhJDpiTrW/3LY9nWV1jaq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZMfmNjqmAFR3b49jWB4vIhAz5GlrzQL9WEb4AvI9wss=;
	b=rdckFxuLgdXk/5sSRuQ3nr2YZdtmLrOGoRbVoCwMijhMsRKdfRlgK3/3tHipw0YfYEKN
	 hfAbfSEHgTF2kMfTi17a+11U3TE8FLKRtVIKAkJuGhRRzBB9akH1HDy/2sEU+t3i3TfD7
	 fPHghfVTljqQMv2pDkNg1c/wfNaw6DMSKppWRD13AXWDNZd4zT9nio+ERnbujSPBsD9gC
	 QrYWmQY5qc2cyYzyM/1ahBx3hAsRMZlZZg1PtCfaQ18ONC/lSCmxrzDH/7bJix10809lX
	 YdOiwx2RKlhr6dXA2mPHV4YK+ec5unOly7TvqoDWXQ3yQ9sRbmlq1hTdkJaXOeFReEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/xhFwSH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B473606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/xhFwSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E307C1F01562;
	Sun, 13 Dec 2026 17:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182664;
	bh=ZMfmNjqmAFR3b49jWB4vIhAz5GlrzQL9WEb4AvI9wss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/xhFwSH3C05zuPg7uk5Ju0Ppzyo2LIZop3Bz37sEiBMwwj6ZGVOwJKVt+93P/j7n
	 UNuICZPRXLMTaayQkaUjMMenYT5hxKFJlkvz4HCUgK5sYdTg+ipO467EwbwQgh5J+X
	 wM1YeKruGYiOIDiQp3rpJdsI47GfDN5ZLbloKwJ3ffWYnxHhpldfkMbAixB0sJ30px
	 XZdR9ItKKjtc0j9m2XrwylEQF9VW56d1YKFbPvaB1nUZ/SidbXkf9ySTVTCc7BFUwj
	 2MrdmhDGoGmL//eKYkQaimS0N/av9eDe50ATw3iM8qgQOWm5B+GrSFtl4VU928FtU6
	 SVOZiRfANF9xQ==
Message-ID: <sashiko-outbox-267073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sm8550: fix the swr2 port
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213171731.26596-1-zy349931@163.com>
References: <20261213171731.26596-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 17:24:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sm8550: Fixes tag placed outside final git
  trailer block
--

commit cdc8398f68747846e0b2239da565b1b9fe1979b3
Author: Yong Zhang <zy349931@163.com>

> arm64: dts: qcom: sm8550: fix the swr2 port configuration
>
> The TX SoundWire controller at 6d30000 reports one output port, but the
> DT says zero.  The driver then logs a dout-ports mismatch and configures
> the ports from a table that is off by one.
>
> Fix the port table and, because qcom_swrm_register_dais() numbers the
> playback DAIs before the capture DAIs, move the capture link from
> <&swr2 0> to <&swr2 1> on every board that uses it: sm8550-mtp,
> sm8550-qrd, sm8550-hdk and qcs8550-ayntec-common.  This follows the
> sm8650 port fix (commit c0bec4b58b8e) and the x1e80100-crd DAI fix
> (commit 74de2ecf1c41).
>
> Fixes: 61b006389bb7 ("arm64: dts: qcom: sm8550: add Soundwire controllers=
")
> Tested on the Xiaomi Pad 6S Pro (sm8550): the mismatch message is gone
> and playback and capture still work.
>
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
Should the Fixes: tag be moved into the final trailer block right above
Signed-off-by:?

Git trailer parsers and stable tracking tools only recognize trailers in the
final paragraph of a commit message, so placing Fixes: above the testing and
AI-assistance paragraphs prevents it from being detected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171731.2659=
6-1-zy349931@163.com?part=3D1
