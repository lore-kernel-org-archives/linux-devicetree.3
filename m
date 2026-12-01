Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140897;
	b=fGWRdipnd/SP7RqV9ZYNCme0jL/Q/KTkcxfSq8o6NlHoJ/G1iExEPEwqktMl3vRQLv5X
	 QSnKWLwTATPTpt1o6N8133KPuEE7yYUMa11OIqhzULlCD0e7AQlzKmaNwZZSB9kFnzzRx
	 COPjjLV+XGAoAGE6WA8tYec424PqfwiLCf3xdV14ZV36fVcfaY8yR8hleuqUi7Lp0qp+x
	 d66rq7VPNoQeHC1xLHvi+XGhXDaGGoN6WDslhxYflLMrBM452dipJ+7QB+Ao7ItzppD/t
	 RQeqcDW4MMzUx0nuy5SoklQT5oghp/fxwHLnpeadCMkF+KzBX0434buHzsgZdKh285g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
	b=G0MBhYGTGYK4NpDbn+F5EKKqkZmfFXQ553czrS2sb+Kk1RdAMlG0VCA832A4HYuATto7
	 hnC/H5htJSubYOOD++djjV4VLGQGdbp561XgglqBDUuKHrqiL+plth+K9oiH1fr8iuwJd
	 NMcif79AKg7bdkYGQERUseb98t5RDGQp7VAIiirwCeESGdkBC9Bm8NXD83WtKb+659tmg
	 jcaV2Lc51j/GnSnI/ELD7KUSGQCg8Jw2yw8Hs5PYdIPdF+N9811GNmY8AZkc0odesVE39
	 aWSjex5XnRqIjbI57sD2QtT68YcPi6FwLHPEl/jNAMfDc8Yr4L2864O4NV3A/AyxuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1397E606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1397E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so11488187a12.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140895; x=1796745695; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=M+qfHQ5IUhTHUDE1Iiys2chP1jxkH7vkOfsK63daRCDB5gEYxB8orx+S65YsmGZXov
         KMjaRhxnnkWDInvcE/+1NKupPuM+SE09MU0D4FGkIUse8TBlo24n2wL6zJta64nmtFgL
         KP3M5UXQgLc7dT+bz3QPjaQ3ajvx6C6j9M+ogN3m8GsBA5jikGTaW1WAEyFWX4QZ9s/4
         N0HNswA7bDAg5VkTC2HthSL1CyEPbtEe21Q6CT4VtwytEzCCvMY3AD2+HPTcOH9qfn3s
         tPFSarwg56fQkCu3Ed8BBol/TfPJStyzCgk1HHNnIC8aflcvI20ctLouHLdtEbi8hViE
         IFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140895; x=1796745695;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=gVtgMm1VT5zx9bHHPLqi/SovzECDUhD0Ta50qNpk/a+/I58U57qH0PgWGcSmmy1jzH
         ty8CPXzN2xAk1FwXkFqyDYuq7JHEE7UwwCjBZnpfLxpr/4jGr8OY0VRxodm/t6cgmnF4
         Zge2IkJbYs+uUeszlxU3NSUELIR9mv6A5muaQwb+9zDMDgOuaezpr04Fo3QX4KIPR271
         INdZRoJy4EGdOQed0/NjACLJVm0QfVG3WrU5lS1meajRsdQU+lX+x+aEvUyc0plBr3So
         pPIWwx7CXNKKcMjNcZCelsWpbc4QxWY41hxPaARI1tI1OM64xVosF+oGnRwJmXF4JJD8
         vjKQ==
X-Forwarded-Encrypted: i=1; AL+hErHfd+InBlG/HjOTUPDjZI8IA+CqacQTuV3vdXD1UVTzmDFG1V8Ww+hthwtRfTkDX985czl/GCitnOle@vger.kernel.org
X-Gm-Message-State: APuU4Z/iVnp8Va2jUKpI2G6IIwmEd7MhoM7PEe+Dx9aq+jvasDzotBj/
	PBhPIM7bC+KOuLmKQ9qIMHygO60RJyEQqmZnF5dLHGsYbyPYglXj9J0JQqjHEqFFrL0=
X-Gm-Gg: AZFdTZe8psztN/Uq6mD3lJCRUKIOORFQ70bfVs5l57jfY8XlPrzKVUAQ0ijQTSZ7Umc
	DZn/s/9Fv+A0/vgO0oxjKLakb/3zlbOWVeS2b29KkiJiBBxv3RGl7S4xvgJN/jsf9Udtc4OkeAe
	n89llDNrTkT10cYPg3h4J/idJ1+GwDx6vF86akRb/dnjTGDsvpO97rYVo9bZUnjxyytdXjiH1yz
	1ZXCSlrRMvHmFVUeHCu0PeICBNH1LlGHdw2XXF56AwnclSbwMXHcV7JnllMAzgs+ZyHB9be5gxC
	rsOk7H04k1BtrS+2RLKhhtH6v4wmj17N4/gTlGc3owvM/KwERF/V2nusqOuwy6ZMnuWyU/4f5Gl
	dzq13wW8TvaaJN2bljWkdxCH3WBYfMPG7HpAoIAi8JS4NQCnHTOuR2C1s7A6n5QjiotC6HEtclM
	6UUGD2AQsw7pA+dkC/DBBSjCAscyaOfKUbnrDUYAVhww/7UIhJwjeK9Kykt6N8nwOkrQ3wvYxEv
	4lQ9pQQyVOO2nTOGwlHgmBoB2BgJNQ7z1jZd7Bf9wXv2EWVDA4eUbFwRLuq9vqiiqvqQHMjHB1c
	DExxVze1W3+M0/QZm+8OEq/9T4NaeK9ViAlrbM27nULvDL0aiTWCQz35YZWVf5KZQQsBJCqHuV7
	7u+tF/fg=
X-Received: by 2002:a05:6402:4447:b0:6b8:6f17:5a44 with SMTP id 4fb4d7f45d1cf-6ba37eadbefmr25548446a12.24.1796140895149;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:34 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/2] Fix swapped CSI*PHY & CSI*PHYTIMER clocks for
 SM8650 CAMSS
Date: Tue, 01 Dec 2026 17:01:17 +0100
Message-Id: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2pq2PERX/odhMdRBRi0lHSQaw
 r8LuHd5knPPnUAoMgmckgkijSwcugXsLgHXYncjxdeFwWpbGKuNEl8WuVYOvYhyz+AeonJCOtZ
 IWY0NLMs+UsPvrXqpfiyv+k5uWFOr0bIMIX6229Gs3v+H0SijbKp1pssUy0NxbpBj34aO9i54q
 OZ5/gI5hbB/zAAAAA==
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=882;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=SA2/goEtNIDYA0HQl9EWul/Q8KQoKvtQzsgrTI5XXdw=;
 b=ArPCfxdZlx+P33fWy9BVB+7aTOh6r8J05scg3Lqh4HDOI+OuMoxR0EFaq8x919JjUvJWLtf01
 3+UBowljOegCzy+t8quRUe5QYEjYQGJz18KuOvcowz5S4xEoSiNi+Fn
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Just a small fix in the dt-bindings example and sm8650.dtsi

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Add patch to also fix up dt-bindings example (Vladimir)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com

---
Luca Weiss (2):
      dt-bindings: media: qcom,sm8650-camss: Fix swapped clocks in example
      arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks

 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 arch/arm64/boot/dts/qcom/sm8650.dtsi                           | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

