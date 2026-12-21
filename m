Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847818;
	b=b3dE3HOys6cIqXy4uFBakmE+H1jsdQfQ9BKfu2oMIfPquj6cr6mTImtR65SAqQAkGGSV
	 TN2ZNRAfdtFC+2uYt6ZWlhiHoW4JhrU5CkdauMcdSAaiWDY3ieTnysaP63z5JdjZV3Ium
	 /usZAFXYXDRh1Qd8HyAwn7OGct8xczqln4N3RXXKyVrYlmmmD535X3i0s9KKPzdgsvC6l
	 X628Lo6zy1lRTSKphwoJ1Mh/sN4Hx/D+gJgeGMNtoOvkhEPHmnjyRr1qGRNNKsJUII4BC
	 0ZPuyzjLHs8u4e1RryKQcxKY6FUaaPr3rzvMAY4Leiw1T4fpRiyhHYKlqp35MZEdWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gXmS3LpARFU2MhSNxE9sj/xRhoHjhLqHjTd05RO5Usk=;
	b=NxFJlhvXidu3IyXj2ljfTZI2JRCv2yC1vuznnYk7aKGmAW2Nuu4LnikhpKDeG6s1aFnq
	 t5TvUDOmPGpP8NtdejMPs++LrKcp1AmDKXqKMtabrar5uCJ3bCI+ka4hY2ltuD+8o5hpl
	 wVnBTRz2UlHgDFPhoSiVLFtqmKVDZ6BY3s6XlFptB1PY5y/J6yJsyqKA6rQkbmV3dw52J
	 LSggpyvgyuW+SMPFkzz51DjAelmcyJYlG/x96r9/ChYCtK+KU0GPQ5mqC/PZuhwcFa0VM
	 ws9/aHcp/vEXBzItps5gJJtt3Mvcgnvr5gPBZO3f4GkhrIgzjsC3TqLUcF+ryEPdXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M05zy2jY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A39606A33E;
	Mon, 21 Dec 2026 10:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M05zy2jY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E96F1F000D9;
	Mon, 21 Dec 2026 10:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847818;
	bh=gXmS3LpARFU2MhSNxE9sj/xRhoHjhLqHjTd05RO5Usk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M05zy2jYO/P5oT//Y83A3MvdcPbAr0Cw1OVZLmBwVx5WSHYaZvYUYCOHJuESoy2+P
	 RvwXOB8eOKS/hU9ie4b+k58pTGJk7rOOQcTb9T82QOYJNDWM5Ag8Tdv3AjmsS1ePb7
	 w8/zbLUYEEiJwVxzlbslv2kzlfFQL8KHQ2+GqmlXjUsJ1zxA2/fFadskHDgXc3DiWQ
	 weD71Uyic/cte97uFvqQpsaGWZZE8AOR8OW/aR64DbLCj9pw8dxSNpmmWOQN9ixjrP
	 tV340w0obxTwlQS5jX9CsTiQ87dYq0hBDXmKe7SOyMwCYVNBUK8ZO05VbcGBaXkkkN
	 qKSStNYaYH2dA==
Date: Mon, 21 Dec 2026 11:10:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Pengji Li <wjjsn@qq.com>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com, 
	johannes@sipsolutions.net, devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org
Subject: Re: [PATCH wireless-next v2 1/3] dt-bindings: net: wireless: Add
 Realtek RTL8852A PCIe devices
Message-ID: <20261221-exceptional-traditional-partridge-69e8af@quoll>
References: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
 <tencent_FA67B92F98520FA67F5F5FD2EC00D1543509@qq.com>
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
In-Reply-To: <tencent_FA67B92F98520FA67F5F5FD2EC00D1543509@qq.com>

On Sun, Dec 20, 2026 at 06:18:29PM +0800, Pengji Li wrote:
> +$id: http://devicetree.org/schemas/net/wireless/realtek,rtl8852a-pci.yaml#

Is there rtl8852a non pci?

> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Realtek PCIe wireless controllers with device ID 0x8852
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

> +  Realtek PCIe wireless controllers with vendor ID 0x10ec and device ID
> +  0x8852. This PCI identity is also used by the RTL8192XAR and RTL8832AR
> +  devices found on the TCL T20 Pro.
> +
> +maintainers:
> +  - wjjsn <wjjsn@qq.com>

We do not take anonymous maintainers.

You received several comments about anonymity. Previously you were
ignoring them, but nothing is lost - we remember.

> +
> +allOf:
> +  - $ref: /schemas/pci/pci-device.yaml#
> +
> +properties:
> +  compatible:
> +    const: pci10ec,8852
> +
> +  reg:
> +    maxItems: 1
> +
> +  ieee80211-freq-limit:
> +    $ref: ieee80211.yaml#/properties/ieee80211-freq-limit

Drop property and instead reference ieee80211.yaml.

Best regards,
Krzysztof

