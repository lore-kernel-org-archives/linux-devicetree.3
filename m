Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888956;
	b=fFPqXo6NJlXIcl+U7+JP3hsR4FBkH846OyZM11SgosIbxVjyKgFgglArOqzj1vH92MOf
	 +eWC1Pf4BNO3C+mcD5owPwPhA6Fj6I+0/pvas3RSwWR9V1yL5OHRjyPlHtJvAyHRPa1Z3
	 JTADM2yM6vyih9h+truPVDHnB5QM3O2eNXVRwJq6Nye6x+KNm3HJlLx0dQv4+J2now1Av
	 z19jXUyMTg3HFz2rs/QsXIe5W7Q0Ba73yvmpWAxvfBJ85fiRycOPHTUfeTswH1bbkT0Jo
	 /VQiARM46CWrBs7lOGgivNHEgNteFjHrnXkZrLHFpJ5fkbptkv7Oh/ViXgG7l12j/tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
	b=Wv0AgAoC4OXfHN8OvI3slUlV1eP6hYHRDAI2Pw2vZY5XQTygESfzxAMe0TlhPIxpMlDD
	 vRZJE05r41SFYSK5LjnQpG/0XZTZeg6cAaV4HlzrZP/3IVkFohvisMGTuJXNMWzigWOoT
	 +iapiLSFvqc/ur8+NhFaEyuALiNe2HunSgRZ/KC0OUl5Mu6NghStxGuIWrhcyj3Tpon/p
	 MMmrIOLzzjV3S2wRMHiZD5v7oTDr2obSlcAhTJdlh3FD9ZYxd+0spJOrg2h+w4PjU+SBa
	 AJlyp6XLBnw3qh8BycEkNsojvMzgYYokgdcJBTJ7HOrAUrkCncxR5HkDW6C+915YsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVkEERbi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD93606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD93606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVkEERbi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so6054815e9.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888954; x=1799493754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
        b=rVkEERbiNRlVPxU1FyqGrpzxzManlDu0eWLTsOZKQIH+2xMTJxGnz8d07NnWAMefl4
         +/TVpSUndGgEVdP60b3yp3LUstcHrRKZNeqdNC2ieO1iibYHlTw/Wuc63EEgP6e6pFlZ
         ZauonTtPI0ZGQtqlF9/4Mmrt2q1FfN7xylCo0Zv97ygeJ/qRIAylwvzS1lJHKy9DGa39
         lFXGU+lU0HGexPfnXsMVIMrMv29sSYIqp2lzoc2DqQkSp8n9+vAOjjr+I4xfGICET8SU
         IF0pLVckHdfENbr31CC/suWTzAZnOK8G8loVbYZo3TJa66ajZS1kChlFfJwOxumDKZt6
         3NSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888954; x=1799493754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
        b=zmEAaS1L0fwSfJDr/b6OkRPElnk3ZByntsOihYqLpKZFMOdJ+TZn84OYW2ivO+nAyi
         Ev+wkVgfsfIeJN69EISIOh5BX53Ex9/K8NnpIbYifhDH8DpdaTXix6NeMzvT+ZXyHMa7
         1kEmYRqOogNmCROzyxCI0j7P11OIcFjSddk6Xd+iWUmIBVyHQ37hWPeltYIuGc1cqLJu
         Y4sIjzzH++MKwbvQUB4X4Sq22+m6JEz4sfCwcRxTwa6p1t6Udrff1X6HN6bCrqfC2l8/
         ORUTnYod1SibsoYZT9AArS/SVZUYJlaAxR9LoMNWKNuPz6f0rf6mjj7oP4LoWvQBboOh
         Ci6g==
X-Forwarded-Encrypted: i=1; AL+hErH3X8CyJc5BDUOYGUcubIHkTDK6l9yH7zWBe/dq5smDKmTntUF0Ze4LWKcflLXrbHc4JZz8ybyUGkpc@vger.kernel.org
X-Gm-Message-State: AB4q+uFlwwRsV9tw1HD+i4tSJt3qjlmUyOwe0at3DKNYrLHvdKhQlUbQ
	LBQVaMxjT+nSK4OgImqX9r7k08K/lxW55fsQIxbO4ClJp4P5PYBmfAaQ
X-Gm-Gg: AZFdTZfqHGDDFiPTQqYlmRa41ZwnnI5AHLqiPA0wXnathn+N2eUCsE2Dn53eSIBYJrS
	0/LY3XZ2RuCkafzRB3FbHkesqGwF5XXfHgR3TOzlwdN0t/6iQA99FiUmvwP6UgBfcPRqvI6npTR
	ZLY34gdQcMr7qUlUyPOimYofur1SnWGsEXWC0aE9jSvuy2fm/pTA63YV0/qBhOKiT7Qp7uGQhag
	0iBzvu4EoyY+cTs3VzXpqAOHo3SVLz02+iiO5ftQHP8jp8AKan0DUgtWeA6DtgiNiu4kH5ONk3C
	E/L3Tba6iqkVSOvYvpJXx68jhw7CbGrJNpwLjnlinQ0Njm9GD5Ob2ws+ub/YnFYxwOfdbvYEjdr
	LU9t/7XAzQvOi3/dIBCzkaFimNscHcrHavB5Nmbof7q/zJhhOkftaEBOZmctbKYLM/3nZWx4aId
	vLWTEn24Qx+3dPhRi/a2TE+kfrm4t+VVZhsykP9szCoQVX1vDVllLoktWZg0AKviNDzQn2IVFX3
	njye5u6FlLp8rEisUraNgP6lE5EqsjtncR3mNmYZ7sBbJBMjXShq+RWDtctzzDYP9ZV66GZAskB
	ErKt2ThWwfcGVB+i5OjcqYTa67Oe7hZkbSY4K3STZSN6
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr551319135e9.1.1798888954109;
        Sat, 02 Jan 2027 03:22:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Add Xiaomi Pad 6 display panel support
Date: Sat,  2 Jan 2027 11:22:18 +0000
Message-ID: <20270102112221.5509-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Enable the Xiaomi Pad 6 (sm8250-xiaomi-pipa) display panel.

Patch 1 adds the xiaomi,pipa-nt36532 panel binding. Patch 2 adds support
for the Xiaomi Pad 6 panel to the existing Novatek NT36532 driver,
including its 120 Hz, 90 Hz and 60 Hz display modes. Patch 3 enables the
Pipa display nodes and describes the panel supplies, pinctrl and DSI
links.

Pipa uses the existing SM8250 dual-DSI path, with DSI1 clocked from the
DSI0 PHY PLLs via assigned-clock-parents.

Based on earlier downstream Pipa display work by Luka Panio and Armandas
Kvietkus (rmux).

Illia Novikov (3):
  dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
  drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
  arm64: dts: qcom: sm8250-xiaomi-pipa: enable display

 .../display/panel/novatek,nt36532.yaml        |  16 +
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 122 +++++
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 468 +++++++++++++++++-
 3 files changed, 587 insertions(+), 19 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

