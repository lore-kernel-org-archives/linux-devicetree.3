Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309723;
	b=IAM5mEzhZDKNM/V/zwxUA75NbpbM6OPJ0KHm6nFBESjvjuhQxjhxhAU0z/fYxKaCZxFE
	 lg90hS0UptF3aJap9ObEEi+8SJirxhYYNoI9Ro+mznldDzOjhUH3TCGAElgEtDTGaPDJ7
	 C4r6hJHkgwJH/OY7KdE0PU0oygF5TkrJJP2wHvBxMLZbDw8KC/7yHTKl8KAoF3wEKMf+w
	 zT8eYV6mCaVyqvKFyIZiuELMbrgyZci6kOHkze3LEkzbczXHIyGpvZmeMgn+KU+RH9hUN
	 anQAUPxhncn/e8hQBUxugPj6ZuWJxXnHWXsVZ1nZtYg7MBo+dRUGC332Uo1DeHYZA6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309723;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=kbjtC9bcN3ij9vfMTgidiOU9Za+bT7bpav9MfB+HrRM=;
	b=kjXgZeWZQOOrtDuvJL+E0GODxlf8BQwl9CWSIZ/+u1R2P+2oo67eGCQzlwLL2LllqTNn
	 3ch+NodThq7RqrOuoxL/DzrJKGi3yc/AeF7XaqM6EM90emwCmkl5h9+OUaL8C0bNtfz7h
	 CAX+2IOCe1fnKHyzkH8owZpqVjnpH3OxajAkgmygHVAHp/oXzmQElt9S4fjJez56WzMbw
	 b/y8ubi5VsR51cHPng9KT7lV5q/Evyb9FeUSnERFf7OzWqqw26irqc7SIt25OuWwh2LQ1
	 Gi83lnq4PyfO8ubwCYrxh3eAC6FPIv6NxpdCaz1zlq0MBXAkyHMtiIY0IfG2fk8GAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8FEWzVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FEA606A31D;
	Tue, 15 Dec 2026 04:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8FEWzVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567321F00936;
	Tue, 15 Dec 2026 04:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309723;
	bh=kbjtC9bcN3ij9vfMTgidiOU9Za+bT7bpav9MfB+HrRM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=i8FEWzVVwhBWyKsoYGpNUI+F8CeVecQsaI7za0KqLv0FBeE2snKMPe1MaQ1uBXdUW
	 pRKx6CSzD8/eKyWd7lqyV4gF5Z0pAoqPK2bEL9JS5khsf766mbwi+TWshIfK/066XS
	 Lr8QvHuQ4oYOLhc4w74yJEGHmzLzGiKv4qsI0sJFQtNwSobHWQ6WiQlmOEd8e48ReE
	 JAOvLEkGBhVnwKLkL6XPEQyTd7TNxDFv8yGIOBDcsPonzV11OSSgorM4v+GcntIgmn
	 MX6pjOkmz1K1lmbi4Kt/IYQoJj19VuXKR7Ww4JN20jTqQ7MdGXqb/Oyj0bQtxm/ahR
	 JzGgKhNDnmugg==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: phy: qcom,snps-eusb2-phy: document
 the Seca eUSB2 PHY
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
 <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:41:59 +0100
Message-Id: <179730971924.23258.10325061754995244010.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 16:44 +0100, Bartosz Golaszewski wrote:
> Document the eUSB2 PHY on Seca. It's compatible with the one on SM8550.
> 
> Like on Nord, Seca has three eUSB2 PHYs but only two QUSB2PHY block
> resets: the HS-only USB20 tile is reset through the controller's own
> USB20_PRIM_BCR, so its PHY has no reset to describe.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
