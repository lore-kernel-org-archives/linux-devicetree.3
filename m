Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178500;
	b=d0+ZgYZuMvBP7UaLlfj9u2K2ZyLcrM5nGdkXen+D6LkU3QyhgPTdqdItyxuZ61bPIaJN
	 tfnZEnrauz7m77TmzjeCnMrM9Eghlp6D8RqZZuhe0R+aWzfmt1fSEeGayOnCJq4HKPVry
	 c+8k2taFcliPbx1WDCJULz7sQlbvgXr2qr3W2EShtU4rsihvXgzy/p58b9CUT+/q8MYdy
	 h1HS2Q4+8TA38cDh4PEIdDNRS71OYXX3wpUs0CeER7PpVpi9H3wXgOoY52byViVkWvnWa
	 BNzWZr0enC+vmE98GTks34dMHzU4nOd7aI59n6Rr/s1fjOnCVQFjCVEFgD8fMkwmGhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R8CwYb85hQjgNAvK9OTro+Vbm6U8CimxQ9foLlrttoI=;
	b=KEPorJf3xp/a8fgmnhmnJekwd4H4iY14NW3eBIfGL8/kgudx8uhp1YcWUrkRN2EwAWbb
	 kwkA5mf5fWWMvAJCXvQ1gAaP68yn95vs1Qsvx4jBN1G//fYjXtBp2GVec4VCSngRIJPl1
	 iuR80+v+J3P01Ba9sZt59DL7Q89OOyHtajOR8yc1zsHewSat+OK7O6yRp0Cr4PgUdXsoL
	 r0ZWJlE7wfPQnoopCmJojanFsMEr9aLG78h/Kv8Ea47BsZo+w+Tnkpfq/lUgF6Z3uWMg2
	 lsbANTPP5cKU8GFKohC5CwldM7uZThT+4NFOsQErnrfMT04cSbco09bmnC3QgiEsOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csuJeRY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C78606A32D;
	Sun, 13 Dec 2026 16:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csuJeRY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703991F01568;
	Sun, 13 Dec 2026 16:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178500;
	bh=R8CwYb85hQjgNAvK9OTro+Vbm6U8CimxQ9foLlrttoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=csuJeRY2qfdXmXScvqjxQYTiFbOET7C8ufZ2/Vfd7YE1lfhp9Ql8fHd1ESGYIN3H5
	 Dsj+8et5W2jcdUU7jAsGvGjkAveFv+0hG7iNDdDg0RLj6Guo7WobXcsiHnBoAwqQW9
	 nwa4a0bJBTRzh4j3o7g6Y+AjFygK8WJlvblF2+ghfy45p6/TvXzpMERJFBgKxLSDbC
	 pH94nk2fn5AWY8vyL5/OwkeQd2dmQoWb3Dgp0oY7QlBD9qk25cIp8tmdGQWb6amA1B
	 i6OcDNbtnfm119nBWdUo57IRyNa8UzLi3lPlUCUkwaem60Un/12zlymCFNtU6nZ/KZ
	 w8Xje5i8ue/2Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe WiFi/BT M.2 connector
Date: Sun, 13 Dec 2026 10:14:34 -0600
Message-ID: <179717849305.1234987.11202991064332089274.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-xps13-m2-e-connector-v1-1-19e4a13d0574@oss.qualcomm.com>
References: <20261211-xps13-m2-e-connector-v1-1-19e4a13d0574@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Fri, 11 Dec 2026 16:42:36 +0200, Abel Vesa wrote:
> The Dell XPS 13 9345 attaches its WiFi/BT through a soldered-down M.2
> LGA module, wired to PCIe4 and UART14. There is no M.2 Key E socket on
> the board: the module is a shielded can soldered directly to the
> mainboard, matching the M.2 1620 LGA form factor.
> 
> Describe it the same way as on the Lenovo ThinkPad T14s, with a
> "qcom,pcie-m2-1620-lga-connector" node falling back to
> "pcie-m2-e-connector", instead of modelling the WCN7850 PMU-internal
> LDOs as board regulators through the "qcom,wcn7850-pmu" power
> sequencer. The pcie-m2 power sequencing driver now drives the
> W_DISABLE1#/W_DISABLE2# lines and instantiates the Bluetooth serdev
> device based on the PCI ID of the WiFi function.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe WiFi/BT M.2 connector
      commit: f1716d2aa2a582703ccfbd00586b541003d2641f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
