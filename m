Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017954;
	b=QisWokowg5fo3TkDUXQu1FMhJojVccYLyMPamGe4ek3ebbCxECh4u9T583bY++Sim+aT
	 OTHuxbqTomLTNUJbkEZneMXr3w1I/3sirmdIZF4uY4jNGAC9DASprwOuEdEXDP6ECxja6
	 JbH+Djwhu7rFudny0j0bCnr8KwRm7Wzk1S9BY0xS+GMlrVsIDOqQuIS/ie3+PA21KgDh6
	 0haNLtFmW5OaM9ZSUaBtg6+JtMBZdlNv8SiixuAyRtshNmNnK/LayjxIhI+VOOqRA2muE
	 hfRxJUOcC1egzm97/gT1FI0qgnxFalvzM1NF/vk7PlmP5nodYcWaXC3Xxs3sitecwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cz7TYjipHByjLbwwmWgSVngxEEL2Ys9EMfyu3gjg0mg=;
	b=bUOdblLJH6Mv4szoLK3KhvZ6iKMpJfZan/95e0T5B3LI4WSAVDFhJJ4dSEn3bKqBE+yT
	 OA0deGaULS8mIth+86hbDY2qdkatZRBpmeyP44j4X9ZboyPTmMmdkdafq0SJQ7PvbC62i
	 yI/anv2HOBixsTQGYD0ydj3KQs6cuMZDHG11kLTB12ow13n/LQagan5fCuj2o5NaskMS7
	 5ldmLPsnqme5Frj0NJlMA0Gg/0owiJstb0h8BwD4fqg3JGU1i6OtK97t+NFTS5OxNyKwF
	 kuHatwskb0h1vqUfGTa8hs+uRZ+W4Gv0BSI34LloNhKL1j49swK2nPIBl/+BF7UQbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V67c4Zrz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CC3606A33B
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V67c4Zrz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BFCA1F01562;
	Fri, 11 Dec 2026 19:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017954;
	bh=Cz7TYjipHByjLbwwmWgSVngxEEL2Ys9EMfyu3gjg0mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V67c4ZrzCCpEYClehAlkXZA9CqFznvRh3lNEH6ondSAYvTuQib/ZhucjExE0qVwNJ
	 fr7iEktB0UxA8hY2ORdbco6dDW/49IkiFBiWUo8eWzExFmoC+CYyAUTxbCtfbUyQhh
	 Z5PHei09cftYSK++aqw8mCAnl8gseNOioAiKI+imI/TbVCux1Rk2DifJYq1C+guk12
	 aA+NLzK1ijenZ+kKCXNRYLruWfLPpmx7vkjwTn//ClqvlQy4oJvFpzTBKn+2egpv1A
	 MrYbLZmEt8DFjz1tmrCN9lCNgfXjnr7L7ttCDTSBcjTJuj0ScD75saWePzDDr6UYLA
	 QE1rh2Ab21hAw==
Message-ID: <sashiko-outbox-264438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/8] docs: networking: Document IPQ5332 as a
 supported SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Til Kaiser" <mail@tk154.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210193823.1419650-3-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-3-mail@tk154.de>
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
Date: Fri, 11 Dec 2026 19:39:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: networking: ppe: misstated IPQ5332 MAC-to-UNIPHY topology
  in ppe.rst
--

commit 77d1df626181ec0943359de29f8985103ce0e222
Author: Til Kaiser <mail@tk154.de>

docs: networking: Document IPQ5332 as a supported SoC

This commit adds IPQ5332 to the Qualcomm PPE driver documentation,
describing its hardware layout, MACs, UNIPHY instances, and clock rate.

> diff --git a/Documentation/networking/device_drivers/ethernet/qualcomm/pp=
e/ppe.rst b/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/p=
pe.rst
> index 04c48cec66d53..00a6dc7ce1eba 100644
> --- a/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.r=
st
> +++ b/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.r=
st

[ ... ]

> @@ -118,6 +122,8 @@ PPE driver:
>      through the UNIPHY PCS block. Each MAC block includes the GMAC and X=
GMAC blocks and
>      the switch port can select to use GMAC or XMAC through a MUX selecti=
on according to
>      the external PHY's capability.
> +    IPQ5332 has two MACs (MAC0 and MAC1), connected to switch ports port=
1 and
> +    port2 through two UNIPHY instances.

[Severity: Low]
Does this place the UNIPHY instances in the wrong spot?  As described
earlier in this bullet and in the PPE Overview, the MACs correspond
directly to switch ports (port1 and port2), while the UNIPHY PCS blocks
sit between the MACs and the external PHYs.

This should state that MAC0 and MAC1 correspond to port1 and port2 and
connect to external PHYs through two UNIPHY instances.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210193823.1419=
650-1-mail@tk154.de?part=3D2
