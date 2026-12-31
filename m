Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711460;
	b=KhjHjeqAIPIjUCClmHw9CNoYqhhdlDf3Lxy7Ov1Uv5o4hEWo/OBLE8Jl3ohDvDgCpK2M
	 U4tJJC/hdpJVVy6wtAm7/dQntngNvr1MxqucT41OmqI0SQng1kOlMtBaX1ylglEEhOCkC
	 eBdq1gvX8+TCGgNktNXUBaKmqn8GtOyhkIKzLqV+HZ6cw+bCyaeppgX4aFYpxV3WkXwil
	 Qw1VInY8R26Te4VLj7w67c7ycPJB3dqgjl19Y7HtnfTtKDWCchFPBCeT7yiBMJMJ2tpo8
	 EYEyqaRd3iwHw7UoNKoDl/ZrG/xUxyYaQjZ0IsAZxW2DPi8T+grYrf2upQmiW9loSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711460;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-JNJ;
	bh=EgFR0aZphj0n/fJZlc97CUpqpw13XiM9fxGGwEMsQbc=;
	b=P8vs9OWEtZQ24Wd2vGWQrqLJ8QBJBTJMYpv0PoEdYCr0nOOZupJuDlganyeff3V8/nn3
	 Ji2oHTkwhfMnzf/9cg5CL4fPJWYjlqx5i0/qQDweazW7csduam5pvvg5TUvhH1aycxLAx
	 WCoM8NIwH2D43aM0K7bUcllLjnaWkvOsjMn4u6PmgQZgqsTewggF4+AR6NJit62AfEMHF
	 kJ4vdx1O/L7BW+nIjoP2AMJimoy770Bq2f4TxUgjJmR4u32+JrQg7PuKRKuCDfCuDAmGo
	 2riHHm+XNpXmAm7lJi4hx/gSYfoEAMH3fEX2TO1NiXLsqN3lsllaz9XEYVRig292b0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=kFtZKGar;
	arc=none smtp.remote-ip=57.103.77.204
Received: from outbound.st.icloud.com (st-2003f-snip4-3.eps.apple.com [57.103.77.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD74606A687
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD74606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=kFtZKGar
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 199E918002C2;
	Thu, 31 Dec 2026 10:04:18 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-b91a-7f0d-a6ff-4b3d976a8feb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711459; x=1830247459; bh=EgFR0aZphj0n/fJZlc97CUpqpw13XiM9fxGGwEMsQbc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=kFtZKGarNGzC9AUdTmvXPEoUAuJA0oJyDpsY/A41CtknnPqd2F3Ers/1xARJTbIVCfnaJwLCjyBVGl8HngHrNcPTDXi3BzHM1DYdZAAZGioEtsV+aFsG8cIPn12FtxPWn6xLbsZdD7WFxVfmt0MtK64w4W9DWvf8VvUbbcBSNGwoWt8MNSBt3BgjQIiKIDTK0XzYDuEMQ8Dlt5k7Vwq0WOeO/K5WHX9u/JoX+kPzhv+mV56RCPO4eajT5vZQuYGeQL7HulSnj+ayAfjzED+7NA5JgfBEATjr9JtFxe7pvbbrCVOgBhP7+0KwduF0jcZ/OMwdXBmXIchRPy1PNUZllw==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 4ED0C180022A;
	Thu, 31 Dec 2026 10:04:16 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 7/7] arm64: defconfig: enable USB_ROLES_GPIO_HS_SWITCH
Date: Thu, 31 Dec 2026 02:03:13 -0800
Message-ID: <20261231100313.16933-8-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX47C3xVuus+As
 Rff6oWgHZqGWCLLTDr8Gl2kEHSKp8LJWL8+KatIGfsiNWVqkjNVGi0zPaRbzNfcL5EzpEbCt8GX
 ZnExYwKohNGzkLw2Q9d7Ff302M20unw=
X-Proofpoint-ORIG-GUID: dddHTxSbG133-vH3T8aRV4_hQW4baLqc
X-Proofpoint-GUID: dddHTxSbG133-vH3T8aRV4_hQW4baLqc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX4bF2uuuJ2naY
 ySWh4o0n1MKn0qTZ0GhkOo4KiFHeIeDKB4+fucyiP4c6S1HXKBNfI5nebI4kv2EW1c41eAD9ygX
 fLl7SHOnsyqkF7hl6ATYXng0qtEbUckQEEhryqtoGywxpQiUCWXlgIhP+6dASmw7Azg8T5loj0J
 fJnQ9O/OkbghvatUpv/J6nPLkd1Ouli5UgLQSDWdS+mcR+O//h2TP1tTsawZw5tLjt8jAOip6YA
 sWOsf9IOkqsdGRW2tBJOJ9CwRb+/PWawlzns3a+dTJAqfkc9gXTmVgSJU57a1s1FwoI41VVQR+c
 wIQDXeqc1m6v6b7WVO0Vsu36OZfPpszRV13XEFHAmbbxii78I674aVx1iXXiAM=
X-Authority-Info-Out: v=2.4 cv=SN/Xx+vH c=1 sm=1 tr=0 ts=6b3628a2
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=NVRLzpS9o0UsCidzZbzm:22 a=v3ZZPjhaAAAA:8 a=r6wCLnMQmBoIQa1eh_gA:9
X-JNJ: AAAAAAABGBXD8VCLTvGvhx+GQnZw73Fley0RkRlBX0+MmSNG9wXwuaMQsMYm9/MtzDDEEm
 PlRlnmEapoAHkVehuubI8B0TtmqwY87WFFQwC+vPGImf9NTWYCRTWMVIB/XjEvmaF4pmew
 QnmYnGM6ehUeAJSHdVJR3wup1O3MAD+QFUOdrT2cwiokX8ZO5TLAfMiffky0JihwIyyBBA
 GGDHfXqhdyKYMJGq0twD0RgyYgmLqnJC2Gk3FczfsR9U04exF7I5cbczBuems++EMyYxF+
 AdgHD+yNM6y2/q3sOVQKpWa/tbJFsYKtBbZ/4XqF02SPkgbRAL8Ttgl/KYtciwO001Ie+h
 5R29HBRMuu9OupqST4np+rrkrrKF7pSrdwkInoPWl0svTXtG0T5rA8GtrSrWMGks/FoOX3
 6ZXQM3ODha58lPjujKZJRZbwR4SjdGt6jkXWo2Nqk2g70kFfuztgUUuquagWi+W9YfUhHv
 33mgi+lQ7v0VTuvWYZCXj8GWiKzvKUGtC/POXUXHAMToluiVA5Uq+QUkMFuNhmg/WC0c/I
 CFyV5YayZPRLgcFORlPMqvM3dtUKxwRl1sxPfk5XG9pAtXrRE7V41VKjZSmTQocZZfEMkB
 DZdrBBrbxkuqT/AJciF3FtyZZKR6y/Al9hbBuZhts2krPAyOm4JknwpDYVA4qD1Z0faat8
 SQB+7pprp0OSR9g/gODnL23yehuKeWDv8dwlbu1oo8P44h2Id7XaO+aqp92vpazPJZUNn8
 sTokuhWNKIUeL/OilQvOX8jJ19fIB8gEGtjPLFLwhQniuvXxqZ8oblksBFOTkjn8KXlITm
 wtekZWGPwuA3suJ6F+Xg28rYpGJcdsclz88Mb6RVwj+2KzhrFrS/HdiCVZ4mzXQVJErZYb
 noSnCp/aK6/5k1Zv2uCCMxF6w1YYskKCggqnWcg5oHxzqp/kGxEJNwRU8LHg==

Enable CONFIG_USB_ROLES_GPIO_HS_SWITCH as a module for boards such as
HiKey960 that use a GPIO-controlled 2:1 USB High-Speed switch between
the USB controller, Type-C connector, and onboard USB hub.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29..f470e39ad 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1288,6 +1288,7 @@ CONFIG_TYPEC_MUX_PS883X=m
 CONFIG_TYPEC_MUX_PTN36502=m
 CONFIG_TYPEC_MUX_WCD939X_USBSS=m
 CONFIG_TYPEC_DP_ALTMODE=m
+CONFIG_USB_ROLES_GPIO_HS_SWITCH=m
 CONFIG_MMC=y
 CONFIG_MMC_BLOCK_MINORS=32
 CONFIG_MMC_ARMMMCI=y
-- 
2.47.3

