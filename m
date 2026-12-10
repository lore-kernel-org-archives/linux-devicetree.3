Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912480;
	b=ItEdHtIhBBxMMEs6TP5aUPCoPLn27FhlA2vRehMs2LFig/YgL3vvf5Ch8erLRB7wbhTg
	 esJaFS9I1u4QwDciInLRrK100fWkR81OPX2JEp5MLaRnjG0AVtGc5UzeVW0Dt7Fo9Ilv8
	 CxmYmXd6AyzbElQMUFQvAT7LSibNlfCGSOt/J3j+bapLjvNIvOitt15xNWGFqRdLfYnaQ
	 8P0c/Py+mDzZmA1dA1lhS42ECUaoxNjCZlcxfaZsrZBB9fSD5RNEqdvUNMLeDgCl0R2Hu
	 jl8lyZqAqVm3hg1ZLdC9QlM8/cNCIDwEv/ifSViglkIVDuoYE4WTmQ9r/sqsA91w/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
	b=MKrXdBHpKrbNh1fm6LirlqWG+nv7IRbTU3e+8wnb6oq7QpN8DgReT35Sj2vHhCXoZiCc
	 of92ceJBJi2DFRBnQyNfdQ0qT1j4lO+DyiW9S/Wpb2XiJqf2OKa49IS70O3XF6dolXWwi
	 J3HN9v0ZXc3YJaRZ32x/U5lfv8iqBFxQ9xBTHh6gVnPUvsDUIp80ZbS//8SjFESpVAA0n
	 hgxdoYCkGKgEQhAeBYKDOfJDsb6PdiTr5i1mZV1HUh6To9uNjILh9Jq7vcEw2dLMrZHh8
	 wKXxntFy1VlVXA/VOVzXJFd+T4ghqXgKL2kqwaGE3YSt4CeR0sxlciEFxoj+l+kKU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ADC606A68D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ADC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so619043f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=hEeiUApEoUafHMPDVbz6nwsq4lXVKy4tMuoQ7tDW/oenuIQWETqWeTmWoau/LjTt0b
         wd/wq+MEWvViEAgFl4K80mHyKM7fdOLYJO9gWdm05UR7ILePSeA1zh8KpxSHNYymb1Zt
         MoCT+uBCl0lSKXtWpyWhpOyo5HjX1JB4vH3h+AufsGReO9dRIETyU70nb8Vq819s/lcw
         ECTAahFAQjUfKjolsZGLsZDeAohHGkFbESJ9y+/V2uqqo3zjIm4FCKcV0ng6hKISVyS3
         YtvnWHQALtiIftwkuKUnMwVAXolyUp4WaH1Rv8EKoUYGH5tMhCQLR8xuRzlKjjI4WiBh
         Oenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=ZuqCEOuh4R1O3jSx+igfQ+afmrC4RHT4i1Hztkz3d19nvG4ddI+UZapmlq/I+VJ9Id
         a0BWjk2go5Qlb8jSjcWzjzcymkJtu/5+yqVd1Grmx5PNCDvIT++GshrFpSWjLuaD8EAi
         VEQKIZ6T412+fVn4O0ri+tyRNtWVJJLhC8Z/Siq18HJEspurhRMdEVVdzXqKZWGU2Gli
         YTjac4c1FkPL9BnXoQVEHhgkkwxtMyRIW1YzVCk5k4ztmUiYAY+w33P9D+vuQUwwAaDc
         qZ8Y7zAEWDsWwYW/+8Jp15vNmAFBp3XNE3rpaW2Kt7Z31cRQeu6BxOQsxt26XJXW5Ba0
         nZUA==
X-Forwarded-Encrypted: i=1; AL+hErFP5rmezVJa8OA99Uas5ZV8hqt3i3e/f7XI4Y+fEnWdGoKBGYURToQFqC6/4C7rd0EugFtOXnUeqPLz@vger.kernel.org
X-Gm-Message-State: APuU4Z9ua/qnDHawoeSm8tc658JU5+k9Ueidskg/NuykObJLHOVVqXUN
	BVzH/3UXXLqR6SdKcZ9TqegM5n5nEdxYdiuzdt/AZeP7Z8EkLzKAKIba
X-Gm-Gg: AZFdTZe+75+v94Pd5GmjuEsAgUckB0kxUZJ2zMl1HeusPU4ddQ2yLSiTZZtPdtebAVX
	K1/qOLMeLlpVwhtfDDDw9NxsXtgAs25oNHu4o3CIUTBoTZopD8pDxaU7LB4AoohKu1LCr+QES0z
	Xm/H6NoCGTIgDoy8DhgumZdL1T2o/ZzSs1nnksZtsWDe/H4NnnVrR/zUlH31EbW9NJjvVVzUlfl
	YoffZMUSKZCtB3bHNlNHffngXCPVSFtIoFrx53DALq9YAI05IwnNpgJsycz8HBXiUmCTfj0OHC7
	D0chQE1tRUI2WZ/9kGUw6Aq1I7rZxxR8QKNQczhEaBivWIooGtvSh+r2Lq6ECiac38G2o8mzrUo
	PZl3WL0vBDM8JItKzfMd6w5jBVDk8OJi48qt3/QlBL+vdpFYjmHoTMTHzaHg7RcfSPH1fo/KiNa
	PtbAjt6V6IDtK1DuiFgVlhIe8lnMSbS2tqImII0Ap7Xf4ND5aLKwUxDidWDwkj/E4yrFXyDLxJz
	Bi7UiP4BKdvtbC3U8umgLUPxi9gxS8CGTU2p5KuexVLB9Y3JFH5pVlrFGr7WiqW/HVggVCVhphG
	qLAfDVXxTxbF4lqDdnoB3Slnio2bPrhlpNVoRJWGSuIu5WkzPwwen4EhNqVNOVDNtQZAkspDjg4
	aH3QrkZ5qMuiX+7JOq4AiWg==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1

