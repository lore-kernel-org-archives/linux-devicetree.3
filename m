Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998239;
	b=jERWsEeoEKtAthg/UJ0JTFgOPVZPvqqmJ3HEVtXLRMjcvjX+ULTqjzgaJcIkT1ppMDu+
	 y6WiE9wokg3DCn8l7biFTTTuRbTI6LcnaioVD/qzlscaF3Nz5Sumzq4g55SP9yrZBYpxH
	 2curKZ0sa90HsPt9uvjnPQ80C4DMy3fBUfjPvqP0Mn/kyV6uZ1g+OJJUijhKyVP4IK2fu
	 KyvCMWE8cwiLRrkyze7QvmheAB7F2kAZj5d8Fx7/JB7T/5HjrbFLPeqhMkt14ZaVgO+xY
	 +Jw0M7+zyOgX4sV8SeD5rBiJax2oiL/su8MqIs6WWGnAQOfIX8bw1YKHHm/Z9fAa/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OAAiMjqmmzF4DsT38TDoM4w3CKGeIBqgEf6X1kO1MJA=;
	b=ReEknqMIkA5QKtmJV5/SRZzTHcjbGFCHrZSyXWGH+dxfq8Qnj4/CQfvioledevGJi1DL
	 VFC2xtmgT1YoSwvPfaLBK7ipVFppZ4sp/gbqU3VbgQFoQvQPiv2xfXl7C2W6j4xZhZtPF
	 CnRUgBK3X5Nujenrq/daJ9hwRM8BKoVy76WEiKSUoAyK8cD4j9UNuBnStTJ+7Tmr21pUX
	 iiAj9VpyBDJBx+P9Wp7Q35DoMj3ZIOwAY+/WBc5+7kQZDbBzqpsbC5Y2RXZFcCCHHyzLl
	 lOL270CU9ulwc572vJ8woDe2z9KThx4h+SbJG3ZCV68dH8RFpy0gTRP++5emjckynyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KIm/fcZ7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4FE606A31A;
	Fri, 11 Dec 2026 14:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIm/fcZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9232C1F0092B;
	Fri, 11 Dec 2026 14:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998239;
	bh=OAAiMjqmmzF4DsT38TDoM4w3CKGeIBqgEf6X1kO1MJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KIm/fcZ7Ehq7QxKfpnzEmvpomrSGqOjftdWi9fNGQzAEYnPeefc/gFlKJbSzXy9oi
	 OlfZO4JnE6HUOAwkkVvaYprWh0/MpVbDnLJzvS9QLBhD8dXnGklYpzyl8pig95AtAV
	 nTSSDiJyjA9br3/5JvpL8tURu/8Y8GnPPnXsbJI/j9uVIqr2TVvkWLQvHGq1TBg63r
	 Utpv2lO5nUbatkdKpqNaNdEdTxIr4jHxLnWQ/fTbU+b69g+DmsChv4RGWfMNY5B1e5
	 bMnB3040TxqOP8JkdE+0nXISGp4Qa9eVHYtRNFQuPyg0EIeihAsfvhDutescRCOslu
	 g5xYeRrIZHNfQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display panel"
Date: Fri, 11 Dec 2026 08:10:31 -0600
Message-ID: <179699822909.886473.3893048818212765486.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
References: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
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


On Wed, 09 Dec 2026 12:38:26 -0600, Bjorn Andersson wrote:
> Commit 'c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display
> panel")' enabled the display subsystem and declared a panel for the LG
> G7 ThinQ. But DeviceTree binding and driver never made it in, so this
> commit has been a source of validation warnings, while not providing any
> display.
> 
> This reverts commit c6c66aa3ef33dc3076c6dac64003b29bd9515b58.
> 
> [...]

Applied, thanks!

[1/1] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display panel"
      commit: f7d8239eb155e913506043f3bc2113e0939a4855

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
