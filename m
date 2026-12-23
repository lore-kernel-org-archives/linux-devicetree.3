Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031888;
	b=ydwY9BzDnGTCTBsexYIod48CNUI8lcEuxRUZY+UFBZ+SxKRWCsKtw5m6vXufRmg6Wos2
	 n5tTOAi3jkAO+qX87TXOikYSvnwMQ8HdpnCsUfFZ1izUyQ8/DrE42p4Ty2HG14e86SXTb
	 F2tQMUtKVj4NpU/+TLON0OzSNrGAqDEk7d7c6W5PqcwspwZ693xEpEwRFmD7ntaT49j2T
	 41COniXeypWNkIm54FrekirJzJmlE54mNFv2q8GEcvdY3PBADJAi/klVQO8MqE29yJ+KF
	 03097ZW8RO/gTUgGXsPK43oVS6syhOH0pdfN2fysoFw3qAsOO0qRQj+IgSbDxMAfMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ymIsMPepDg84VbOdyxK5CoCN5ZuEYHKELtIV4DLmXQk=;
	b=cMdCQna4UJx7oRxvQgUvChUVMol6kzKE7D44OOp0Gfa+kN2Yj0bZ+e111xAfo0AmMqIf
	 qt0TGJtenfwRq1Gy6+hBQmdGhuCrJI7Wgt6pVcZ1nQNOC7GVdUvZBwnYl0R4FB4qfyK+8
	 7tefyqTYLtKP2ayUT/idbzd9lSj7wo0w1kwKgYkv1aF/+wsfOBEgAhLtgxZU9nfFaw4kl
	 1ehFoviMB/YXCzH0zAmqsDA6AmjRzrr/4FfKcOzekf09iA4Y6pkNwQFxlCjVF98/Yxbme
	 iTD4kT0PkJ+HaxvUMb2fsMErsZmFxYlqV8vM1VDH9cerEKLc/iOxaBEqXO0294WkTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWLS9pOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1399606A31A;
	Wed, 23 Dec 2026 13:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWLS9pOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF311F000D9;
	Wed, 23 Dec 2026 13:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031887;
	bh=ymIsMPepDg84VbOdyxK5CoCN5ZuEYHKELtIV4DLmXQk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IWLS9pOTls/Vi447FS0l29s2QXQxYEWsj4bXGzAwINsow3tVA0Wno3ljZ5gCHszE6
	 cY8PeghBuXgi57ZukjdwluAxqC2KqlErdt7jZXwBqwkDw+SJcdB6Hay31qSwk4Wqec
	 Fm/siM2Fbiq5EbNL48KNcs41kFXAIzmgNIRBpF89AbkJgciKxZamyntO7fmr9OgB7l
	 +S9XVnEFzVNvJzq8kwMYchLDUTB7XLIwmZmdlccTSKycxwzsByJYye7oXbjJwPvhnU
	 eHExMU/ZgL19O/Rg2PHhDxihGD+l4f+H7uFJAcbcvZPsSsDqvHeuiJa2FS9EVbJrkr
	 mT22XeC6+lNNA==
Date: Wed, 23 Dec 2026 18:47:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document
 the QMP UFS PHY for Seca
Message-ID: <ayvKAduhuFcMewVt@debian>
References: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>

On Fri, Nov 27, 2026 at 12:44:25PM +0100, Bartosz Golaszewski wrote:
> Document the QMP UFS PHY for Seca SoC. This is the same IP as Nord.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
