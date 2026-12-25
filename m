Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189136;
	b=xAw/g7JzPEZGJZfq8JKd5Fhc5Ntt6hbYJjRIcPkXOeaU+nBH1O+gOVj+x8cnjwu0g6jT
	 DEzCMjCe3lex1d69eky2m2V+NSrCESnfUFSyANAhBe3H1k2HX/rK+wrCr16wr3rg/I65O
	 gtPXYYIBXM3n0qBuk0kitwLe5weusDD3D4PUXjx/0tZdRBe+nfzLewrB8glmX/xin0qWE
	 v2yEBOQYDa5yEot1Au+vMby96+DVzPLTZS6wkmc85MDjnBC3tU1A+VFjTrozU9JGBtCnF
	 Ra1QJbeI5SKcg6oX/rj+o1ayGkn5pI4aTInI8fv/SaEATr7l9wS+j+mSLWqOgANeBrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189136;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:X-OQ-MSGID:From:To:Cc:Subject:Date:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6G7PJUdyLa3xtEHEp/xfsj9KEWLNY8sBIpJmlvFV92U=;
	b=FbNmzSVQn/kTlyX2c27sq/lerq8uQHrwJ12VDZQqKNWR1unDKnJjihSZOOspJaf9B+F9
	 Y1l1Pb+QXCtwd8G2jU4IWnDadQHwVJJU9/R6oi7mxh3xBPDankw3ME+9MCYUJympb5pOO
	 MXqZEPVHEmWhmJ+Gw3mAl5rRv6wbc5GzPWMKQ4feVColLSg9vodw+9lZfwb48lU6qjtuj
	 gTY7QfAeiYOW3nhz+Xasi5aCxsXw7USlSSDgRCaY6Kvl9uUFEjU6YDPnnECBnJCFmWVNs
	 ia1OrWfTdy37hY/LSiM2q5k5ZePZn/q+rv1m8UlQloSVrPLIdFcHMGH5Lep9LCaarkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=kPaRN7Ap;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7C3606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=kPaRN7Ap
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798189122;
	bh=6G7PJUdyLa3xtEHEp/xfsj9KEWLNY8sBIpJmlvFV92U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kPaRN7ApRGeQfbcFsTsx1ah3G8z36bqmNVDbARZMp07nAySuL7WGpSFmmY8q6ohZt
	 2n5K1W2XTeEXtiExYs0mON2IZZA3nt0P6oqNZK1ePN6L+aJMyufAyAmCSgXX8UjRz4
	 PtgdveyQG/2UTiIOKn7c0MMugU6RU/GGCYooGcH8=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id EA83EA7F; Fri, 25 Dec 2026 16:58:40 +0800
X-QQ-mid: xmsmtpt1798189120tng362s9o
Message-ID: <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
X-QQ-XMAILINFO: MMwjR1C73eIs7Cej2W7RhRK+EMnZjNRm/MxRboSetFN49umai7KrpLkEvRMCYb
	 FS17v6XdmdvJN/BtbPuiYA283NWiluxafF/n7uKpqWlW7e+FfrxkpQJEC6XD/cDKElF8IT+zzc9o
	 BQHfOCDQUVJe4xQDMpClbhELE57T/YfQ1YwQfMUlpRwWc22jvNRiYkD16+MlHtgfZ9hMleNZRMHV
	 D1T3hSjbGXdj171sCbov2/s405nCSKxYjDbpNfek7m1dlEh3Zx9tGP8bItfQoU5hAq0vnThaaT9e
	 /slPHbeQkqq46PPBT8Gz2l86zJHY7Hh8+F38mCOL9sjqMJI1FIu0P1/uvGMVzHNuFN431gkZ/vAe
	 DYrlRbPRsGM/W4smlldYhQosny7mL4gmuYRLUAWHLLT+17Fe/hkcEEWiZDASHlVCwd7e7nyGqgJK
	 FwEHm0Ee0l7IhnjjI/6n7KL5uO2oM2/UbYNv5tzp1IjPIn3zx/FSLRFpfSnCQIsauVPckeHlA6ng
	 LVFS8YbR7dSW9NQYiaqSbZoLWwI4pXsUNXMimgVXCXAmdnWNdjpGMld8zfQFmyZbs0D5ZpHumaJR
	 bevEQTZLEAWKijDs1BxHji4zHwCoM2vhk+Fhomj5KCcDK5rG54Cc1etxAqNeTmDsJUMQ9V3j71Kz
	 X/fqclT6a2gPUVyoV2rix5ObTXG7ApJ5Dg8R1EETGdtu9U66iW4FhgMdJZuxs9NkFco10YOc6T0B
	 FZrHbT/oDec43PWjcqqAs9E2NLroA5HbGE89iboYO3T+rLc4LkRfrowdZNq6j2qq9RxJHUGivBjJ
	 OPcdVjs4stQS1FijdRPr4uO9Rj3G2UCxpFoyTk78ZhLJeY2gv+3yKp5iaEgvuRv+UKrpyYfwExrL
	 MoKqwOQqlAd9mlydwZ2bqGNQcHELUxKeNQ25wsBD4JQBp7o6CDO/6BhzV/9SR71WL4qsF+K0IEBv
	 XOvVEftjCi3Go4Jyq6C2eEY4DiNXsAkrfKfA4oNVIYkhWFVHhoa/KVtJWUCXkhQaU7qsc1zCGAOo
	 GXlyomSt4FvcY/9lIunfhzX8nJrURJTqPGTNeB+u+ImxzVsetyeYXmafzTYqzFIF1I3jWZZQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
Sender: pnut@vip.qq.com
X-OQ-MSGID: <0fa2286b51c2740b57332a6ea3fa624a@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass storage reboot mode
Date: Fri, 25 Dec 2026 16:58:39 +0800
In-Reply-To: <179818817042.33409.33747274689612406.b4-reply@b4>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
 <179818817042.33409.33747274689612406.b4-reply@b4>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Fri, Dec 25, 2026 at 09:42:50AM +0100, Krzysztof Kozlowski wrote:
> No, ABI is not fixed. Whatever bindings U-Boot contributors wanted, they
> HAD TO consult it with Linux first if they want that to be ABI for
> Linux.
>
> rock-chips adding some random ABI bypassing Linux is therefore not an
> ABI for us. Even if it was added in 2016.
>
> You never responded to comments, so I need to keep repeating myself.
>
> I will not repeat more, just NAK.

Hi Krzysztof,

Apologies for sending v2 without first replying on the v1 thread to
discuss your comment.

Understood regarding the DT bindings ABI policy; I will drop patch 2/3
(BOOT_UMS / mode-ums) from this series. Before sending v3, do patch 1/3
(rockchip,rk3588-pmu0-grf) and patch 3/3 (rk3588-base.dtsi pmu0_grf with
only the existing standard reboot-mode properties) look okay to you and
Heiko?

Best regards,
Ruiqi

